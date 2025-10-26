
import os

def create_project_structure():
    base_dir = 'C:/Users/adil/Desktop/blackcyber/lib'
    folders = [
        'api',
        'models',
        'screens/chat',
        'screens/registration',
        'services',
        'shared/widgets',
        'utils'
    ]

    for folder in folders:
        os.makedirs(os.path.join(base_dir, folder), exist_ok=True)

if __name__ == '__main__':
    create_project_structure()
