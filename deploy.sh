#!/bin/bash

# 🚀 Agritech Dashboard Deployment Script
# This script provides quick deployment options for different platforms

set -e

echo "🚀 Agritech Dashboard Deployment Script"
echo "======================================"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Node.js is installed
check_node() {
    if ! command -v node &> /dev/null; then
        print_error "Node.js is not installed. Please install Node.js 18+ first."
        exit 1
    fi
    
    NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
    if [ "$NODE_VERSION" -lt 18 ]; then
        print_error "Node.js version 18+ is required. Current version: $(node -v)"
        exit 1
    fi
    
    print_success "Node.js version: $(node -v)"
}

# Check if npm is installed
check_npm() {
    if ! command -v npm &> /dev/null; then
        print_error "npm is not installed. Please install npm first."
        exit 1
    fi
    
    print_success "npm version: $(npm -v)"
}

# Install dependencies
install_deps() {
    print_status "Installing dependencies..."
    npm install
    print_success "Dependencies installed successfully"
}

# Build the project
build_project() {
    print_status "Building the project..."
    npm run build
    print_success "Project built successfully"
}

# Deploy to Vercel
deploy_vercel() {
    print_status "Deploying to Vercel..."
    
    if ! command -v vercel &> /dev/null; then
        print_warning "Vercel CLI not found. Installing..."
        npm install -g vercel
    fi
    
    vercel --prod
    print_success "Deployed to Vercel successfully!"
}

# Deploy to Netlify
deploy_netlify() {
    print_status "Deploying to Netlify..."
    
    if ! command -v netlify &> /dev/null; then
        print_warning "Netlify CLI not found. Installing..."
        npm install -g netlify-cli
    fi
    
    netlify deploy --prod
    print_success "Deployed to Netlify successfully!"
}

# Deploy with Docker
deploy_docker() {
    print_status "Deploying with Docker..."
    
    if ! command -v docker &> /dev/null; then
        print_error "Docker is not installed. Please install Docker first."
        exit 1
    fi
    
    docker build -t agritech-dashboard .
    docker run -d -p 3000:3000 --name agritech-dashboard-container agritech-dashboard
    
    print_success "Deployed with Docker successfully!"
    print_status "Access your dashboard at: http://localhost:3000"
}

# Deploy with Docker Compose
deploy_docker_compose() {
    print_status "Deploying with Docker Compose..."
    
    if ! command -v docker-compose &> /dev/null; then
        print_error "Docker Compose is not installed. Please install Docker Compose first."
        exit 1
    fi
    
    docker-compose up -d
    print_success "Deployed with Docker Compose successfully!"
    print_status "Access your dashboard at: http://localhost:3000"
}

# Show deployment options
show_menu() {
    echo ""
    echo "Choose your deployment option:"
    echo "1) Deploy to Vercel (Recommended)"
    echo "2) Deploy to Netlify"
    echo "3) Deploy with Docker"
    echo "4) Deploy with Docker Compose"
    echo "5) Just build the project"
    echo "6) Exit"
    echo ""
    read -p "Enter your choice (1-6): " choice
}

# Main deployment function
main() {
    check_node
    check_npm
    install_deps
    build_project
    
    while true; do
        show_menu
        
        case $choice in
            1)
                deploy_vercel
                break
                ;;
            2)
                deploy_netlify
                break
                ;;
            3)
                deploy_docker
                break
                ;;
            4)
                deploy_docker_compose
                break
                ;;
            5)
                print_success "Project built successfully!"
                print_status "You can now manually deploy the .next folder"
                break
                ;;
            6)
                print_status "Exiting..."
                exit 0
                ;;
            *)
                print_error "Invalid choice. Please enter a number between 1-6."
                ;;
        esac
    done
}

# Run the main function
main "$@"
