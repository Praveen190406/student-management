FROM nginx:alpine 

# Copy the existing static website into Nginx 
COPY . /usr/share/nginx/html/ 

# Configure Nginx to listen on port 3000 
RUN sed -i 's/80;/3000;/g' /etc/nginx/conf.d/default.conf

CMD ["nginx", "-g", "daemon off;"] 
