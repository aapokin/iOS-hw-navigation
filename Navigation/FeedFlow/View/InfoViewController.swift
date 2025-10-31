//
//  InfoViewController.swift
//  Navigation
//
//  Created by Artem Apokin on 14.05.2025.
//

import UIKit

class InfoViewController: UIViewController {
    
    var viewModel: InfoViewViewModel?
//    {
//        willSet(newValue) {
//            if let newValue = newValue {
//                setTodo(withTodo: newValue.showTodo())
//            }
//        }
//    }
    
    private var residents: [Person] = []
    
    private func setTodo(withTodo: Todo) {
        todoLabel.text = withTodo.title
    }
    
    var todoLabel: UILabel = {
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.text = "..."
        label.numberOfLines = 0
        label.textAlignment = .center
        
        label.textColor = .black
        label.layer.cornerRadius = 10
        
        return label
    
    }()
    
    var planetLabel: UILabel = {
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.boldSystemFont(ofSize: 16)
        label.text = "... ..."
        label.numberOfLines = 0
        label.textAlignment = .center
        label.backgroundColor = .black
        
        label.textColor = .white
        label.layer.cornerRadius = 10
        
        return label
    
    }()
    
    private lazy var residenceOfPlanetList: UITableView = {
       
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "residentCell")
        
        return tableView
        
    }()
    
    private lazy var button: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Показать кое-что!", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .blue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        
        return button
    }()
    
    private lazy var closeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Закрыть", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .red
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        
        return button
    }()
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    init (viewModel: InfoViewViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGreen
        
        // Название вьюконтроллера
        title = "Информация"
        
        // создаём кнопку для показ окна диалога

      
        addSubViews()
        setConstraint()
        addActionsToButtons()
    
        tuneTableView()
        
        loadAndShowTodo()
        loadAndShowPlanetData()
    
    }
    

    private func addSubViews(){
        
        view.addSubview(button)
        view.addSubview(todoLabel)
        view.addSubview(planetLabel)
        view.addSubview(residenceOfPlanetList)
        view.addSubview(closeButton)
        
    }
        
    private func setConstraint(){
        // настраиваем ручные ограничения
        
        NSLayoutConstraint.activate([
            
            todoLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 15),
            todoLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 15),
            todoLabel.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -15),
            todoLabel.heightAnchor.constraint(equalToConstant: 40),
            
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            button.heightAnchor.constraint(equalToConstant: 40),
            
            planetLabel.topAnchor.constraint(equalTo: todoLabel.bottomAnchor, constant: 1),
            planetLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 15),
            planetLabel.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -15),
            planetLabel.bottomAnchor.constraint(equalTo: button.topAnchor, constant: -1),
            
            residenceOfPlanetList.topAnchor.constraint(equalTo: button.bottomAnchor, constant: 1),
            residenceOfPlanetList.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 15),
            residenceOfPlanetList.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -15),
            residenceOfPlanetList.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -100),
            
        ])
        
        NSLayoutConstraint.activate([
            closeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20)
        ])
    }
    
    private func addActionsToButtons() {

        button.addTarget(self, action: #selector(showAlert), for: .touchUpInside)
        closeButton.addTarget(self, action: #selector(dismiss), for: .touchUpInside)
        
    }
    
    
    private func tuneTableView() {
        
        residenceOfPlanetList.rowHeight = UITableView.automaticDimension
        residenceOfPlanetList.estimatedRowHeight = 44
        
        
        // настраиваем делегата для таблицы
        residenceOfPlanetList.delegate = self
        residenceOfPlanetList.dataSource = self
        
    }
    
    private func loadAndShowTodo() {
        
        self.viewModel?.parseTodoData {[weak self] result in
            switch result {
            case .success(let todo):
                DispatchQueue.main.async{
                    self?.todoLabel.text = todo.title
                }
                
               // print("Заголовок: \(todo.title)")
            case.failure(let error):
                DispatchQueue.main.async{
                    self?.todoLabel.text = "Не удалось загрузить запись! \(error.localizedDescription)"
                }
            }
        }
        
    }
    
    private func loadAndShowPlanetData() {
        
        self.viewModel?.parsePlanetData {[weak self] result in
            switch result {
            case .success(let planet):
                DispatchQueue.main.async{
                    self?.planetLabel.text = "Период обращения планеты \(planet.name) составляет \(planet.orbitalPeriod)"
                }
                
                print(planet.residents)
                
                self?.viewModel?.parsePeopleData(planetResidence: planet.residents) { [weak self] result in
                    switch result {
                    case .success(let persons):
                        
                        print("Пришло в контроллер", persons)
                        self?.residents = persons
                        
                        DispatchQueue.main.async{
                            self?.residenceOfPlanetList.reloadData()
                        }
                        
                    case .failure(let error):
                        print("error.localizedDescription")
                    }
                }
                
            case.failure(let error):
                DispatchQueue.main.async{
                    self?.planetLabel.text = "Не удалось загрузить запись! \(error.localizedDescription)"
                }
            }
            
        }
        
    }
    
    // Обработчик нажатия на кнопку
        @objc func showAlert() {
            // Создаем alert controller
            let alert = UIAlertController(
                title: "Ничегосебе",
                message: "Удивлены?",
                preferredStyle: .alert
            )
            
            // Первая кнопка
            let confirmAction = UIAlertAction(title: "Да", style: .default) { _ in
                print("Пользователь удивлён!")
            }
            
            // Вторая кнопка
            let cancelAction = UIAlertAction(title: "Нет", style: .cancel) { _ in
                print("Пользователь не впечатлён!")
            }
            
            // Добавляем обе кнопки
            alert.addAction(confirmAction)
            alert.addAction(cancelAction)
            
            // Показываем предупреждение
            present(alert, animated: true)
        }

    // обработчик кнопки Закрыть
    @objc func dismiss(_ sender: UIButton) {
        dismiss(animated: true)
        print("Модальное окно закрыто")
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension InfoViewController: UITableViewDelegate {}

extension InfoViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
            return 1
        }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return residents.count
        }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "residentCell", for: indexPath)
        
            cell.textLabel?.text = residents[indexPath.row].name
        
            return cell
        }

}
