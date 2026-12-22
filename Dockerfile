FROM nginx:alpine 

# Copy the existing static website into Nginx 
COPY . /usr/share/nginx/html/ 

# Configure Nginx to listen on port 3000 RUN sed -i 's/listen       80;/listen              

EXPOSE 3000 

CMD ["nginx", "-g", "daemon off;"] 
