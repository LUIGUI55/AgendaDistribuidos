events {

}

http {
    resolver 127.0.0.11 valid=5s;

    upstream backend1 {
        server ms-1:3000;
    }
    
    upstream backend2 {
        server ms-2:3001;
    }

    server {
        listen 80;
        server_name localhost;

        location /api/v1/user/ {
            proxy_pass http://backend1/api/users/;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection "upgrade";
        }
        
        location /api/v1/contact/ {
            proxy_pass http://backend2/api/contacts/;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection "upgrade";
        }
    }
}