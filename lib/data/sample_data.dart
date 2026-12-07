import '../models/application.dart';
import '../models/campaign.dart';
import '../models/worker_profile.dart';

/// Pretend data so the screens have something to show.
/// In the next steps this is replaced with real data from Firestore.
class SampleData {
  static const currentManagerId = 'manager-1';
  static const currentWorkerId = 'worker-1';

  static final campaigns = <Campaign>[
    Campaign(
      id: 'c1',
      managerId: currentManagerId,
      title: 'Drink sampling promoters',
      company: 'Fresh Fizz Lanka',
      jobType: 'Promotion',
      location: 'Colombo 03',
      startsAt: DateTime(2026, 12, 14, 9),
      endsAt: DateTime(2026, 12, 14, 17),
      payType: PayType.perHour,
      payAmount: 500,
      headcount: 6,
      filledCount: 2,
      budget: 24000,
      description: 'Hand out free samples at a supermarket. Uniform provided.',
    ),
    Campaign(
      id: 'c2',
      managerId: currentManagerId,
      title: 'Mall event ushers',
      company: 'Fresh Fizz Lanka',
      jobType: 'Events',
      location: 'Gampaha',
      startsAt: DateTime(2026, 12, 20, 16),
      endsAt: DateTime(2026, 12, 20, 22),
      payType: PayType.perJob,
      payAmount: 3500,
      headcount: 4,
      filledCount: 4,
      budget: 14000,
      description: 'Welcome guests and guide them at a product launch.',
    ),
    Campaign(
      id: 'c3',
      managerId: 'manager-2',
      title: 'Leaflet distribution',
      company: 'Island Telecom',
      jobType: 'Leafleting',
      location: 'Nugegoda',
      startsAt: DateTime(2026, 12, 16, 8),
      endsAt: DateTime(2026, 12, 16, 12),
      payType: PayType.perJob,
      payAmount: 2000,
      headcount: 10,
      filledCount: 3,
      budget: 20000,
      description: 'Share leaflets near the junction. Water and lunch given.',
    ),
  ];

  static const workers = <WorkerProfile>[
    WorkerProfile(
      id: currentWorkerId,
      name: 'Nimali Perera',
      homeArea: 'Colombo 05',
      preferredLocations: ['Colombo', 'Nugegoda'],
      preferredJobTypes: ['Promotion', 'Events'],
      rating: 4.7,
      jobsCompleted: 12,
      about: 'University student, good with customers, speaks Sinhala and English.',
    ),
    WorkerProfile(
      id: 'worker-2',
      name: 'Kasun Fernando',
      homeArea: 'Gampaha',
      preferredLocations: ['Gampaha'],
      preferredJobTypes: ['Events'],
      rating: 4.2,
      jobsCompleted: 6,
    ),
    WorkerProfile(
      id: 'worker-3',
      name: 'Tharushi Silva',
      homeArea: 'Dehiwala',
      preferredLocations: ['Colombo'],
      preferredJobTypes: ['Promotion', 'Leafleting'],
      jobsCompleted: 0,
    ),
  ];

  static final applications = <JobApplication>[
    JobApplication(
      id: 'a1',
      campaignId: 'c1',
      workerId: 'worker-2',
      appliedAt: DateTime(2026, 12, 7, 10),
    ),
    JobApplication(
      id: 'a2',
      campaignId: 'c1',
      workerId: 'worker-3',
      appliedAt: DateTime(2026, 12, 7, 11),
    ),
    JobApplication(
      id: 'a3',
      campaignId: 'c3',
      workerId: currentWorkerId,
      appliedAt: DateTime(2026, 12, 6, 18),
    ),
  ];

  static WorkerProfile workerById(String id) =>
      workers.firstWhere((w) => w.id == id);
}
