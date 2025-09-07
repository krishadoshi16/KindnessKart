def handle_uploaded_file(f):
    with open('AdminApp/static/assets/img/products/'+f.name, 'wb+') as destination:
        for chunk in f.chunks():
            destination.write(chunk)