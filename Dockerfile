#using latest image of node as the base image
FROM node

#setting up the working directory
WORKDIR /usr/app

#copying the package json to optimize unnecessory rebuild steps when changes
#only done in the code file
COPY ./package.json .

RUN npm install

#copying all the files to the working directory
COPY . .

CMD ["npm", "start"]