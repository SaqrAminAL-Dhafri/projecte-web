from rest_framework import serializers
from .models import Progress


class ProgressSerializer(serializers.ModelSerializer):
    class Meta:
        model = Progress
        fields = [
            'id',
            'student',
            'book',
            'last_page',
            'pages_read',
            'total_time_minutes',
            'interaction_score',
            'progress_percent',
            'last_activity_at',
        ]
