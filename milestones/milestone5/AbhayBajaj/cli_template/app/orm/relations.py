class Relation:
    """
    Instances of this class can define relationships between tables including the
    capability to apply lazy loading and support for back references.
    """

    def __init__(self, parent_model, child_model, foreign_key, backref=None):
        self.parent_model = parent_model
        self.child_model = child_model
        self.foreign_key = foreign_key
        if backref is not None:
            setattr(child_model, backref,
                    BackReference(parent_model, foreign_key))

    def __get__(self, instance, owner):
        if instance is None:
            return self
        pk_name = self.parent_model.primary_key()
        pk_value = instance.__dict__.get(pk_name)
        if pk_value is None:
            return []
        filters = {self.foreign_key: pk_value}
        return self.child_model.query(**filters)


class BackReference:
    def __init__(self, parent_model, foreign_key):
        self.parent_model = parent_model
        self.foreign_key = foreign_key

    def __get__(self, instance, owner):
        if instance is None:
            return self
        fk_value = instance.__dict__.get(self.foreign_key)
        if fk_value is None:
            return None
        return self.parent_model.get(fk_value)











