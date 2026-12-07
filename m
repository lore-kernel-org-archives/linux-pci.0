Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640396;
	b=5kDHt4crV8vA0S637akjsIvwUObAEYb9MuNWy4gxRKsFtFZnycApTVIjVB4moCAzN49l
	 C6FyTEssCAcqX6J0remEhZA5rfvyo5wPvsIi5IPGUYFKBNBQlBadcf0EC8KCB7rsfEw37
	 BoEp4p2ns7aNokHKohDILN5g1PtZiaJm2k3GeuPsuO9LBa7koH/9ERCYVNkEeRIvj/Iir
	 qRdmJPiuroA6xTGy5s4Na9J6uiBfU/gY+hvlMcvNh5Vt8aS58knJlpdN0vif6F82AlTN1
	 9yOQ+vMpSfepsXhCpyV3cV5V4mls532df2HTycXAHM07jumXTTpFa6lAzCsWq8HTFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J8YsUuhpj7k0uoj6Ns/44DBk2gdveSIoYRplk9xmLKQ=;
	b=vX0ElRZ/lp30A6bu7ZbVdCJEaEYamxxZLKmqhW3JHgZ0sCO2qYor2p+6OtONupcpFI7z
	 qQXDzFk364mguhhk6QWecehPFqg2gJIt8uptDWKz24Ea1VBGmZlfehCQv5tugVn5t+LWD
	 miWmtQgaLnP5Ne0SOx8CG2GvnjfUhoSgtYEp+zgTTkwE9bT3D7XukLPv0bbQ1iY4R5MKT
	 T2fdrny7WxyCbm9SUvor3STqXwcn989unAyfl6N8EfVVsHw/VvoAT2kbaPTbTSbrJGzvp
	 M9eFD0wKWJRkLDKsjbMWjvezgVeLT+H2AicrbIwgpVT5hysjRGjGiR+5pA+DiCfuwiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IueFRqKO;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF80606A31D;
	Mon,  7 Dec 2026 10:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IueFRqKO
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUDL32048835;
	Mon, 7 Dec 2026 10:46:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=J8YsUuhpj7k0uoj6Ns/44DBk2gdveSIoYRplk9xmL
	KQ=; b=IueFRqKO+/ZLReVrC5ZjKIGniyZdFMGNWgBNSTN1OpKw48qr02ImFNhP5
	8bLHHf63Tz2WNV7N0NYpoZsWIbfNm2ldr7iU9h3gOg5BzIbt2jOr6h7LvR78p/lp
	IQStqvpD6eZ8UgiGIJs+2pcbZhf0fhJ/4IvxU4D5p+yGf7hrPuq41wTg7Hd+M+dO
	5zaSo5fQ20xBIV9buamFXSpsrPBEkHCdNzbqf2meoI4Outuxolb0yQfSFjmh6QDe
	aODJMWHdAaTmLaod6eDuUDiomaDgCkyyXxjbah30Brij0lc6gAPL+RWORn/sgcYw
	FF4zgGXjM3h8yH1nKWyk8j4EcfyPQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca430btg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:46:04 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYMwJ1243062;
	Mon, 7 Dec 2026 10:46:03 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gvj77-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:46:03 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Ak2ns2163344
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:46:02 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 619B75803F;
	Mon,  7 Dec 2026 10:46:02 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ED27E5805A;
	Mon,  7 Dec 2026 10:45:52 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.bl1-in.ibm.com (unknown [9.123.0.66])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:45:52 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
        Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, Radu Rendec <radu@rendec.net>,
        sbhat@linux.ibm.com, harshpb@linux.ibm.com, gautam@linux.ibm.com,
        Nam Cao <namcao@linutronix.de>, Nilay Shroff <nilay@linux.ibm.com>,
        Vivian Wang <wangruikang@iscas.ac.cn>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        Jonathan Cameron <jic23@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Farhan Ali <alifm@linux.ibm.com>,
        Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>,
        Yuanhe Shu <xiangzao@linux.alibaba.com>,
        Vidya Sagar <vidyas@nvidia.com>, Hans Zhang <18255117159@163.com>,
        Miles Krause <mileskrause5200@gmail.com>,
        Randy Dunlap <rdunlap@infradead.org>, linuxppc-dev@lists.ozlabs.org,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] PCI/MSI: Allow opt-in domain teardown for pSeries RTAS
Date: Mon,  7 Dec 2026 16:15:19 +0530
Message-ID: <20261207104518.55726-4-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX3dofJENukxri
 AbL7zAI02Dq0K6/YCsEnLrd85sAQE22cB63rKtvToB5djhPhR3gPmDcBFhZlvhIRmM9ZCfgtDyq
 ITNEQ9CPwfHRz5TBrQSYFXgwlGxUsLmpWbpJ3ZWnRPf/RjDZjadcaV73Oz9WMsxJupIx7ZBGYEp
 iZfwHMbp3brcRTPPzzwE5HR88XzYMzoHMCSyZehEx8pR0NelbkVgp1kuJ2C090HNn/PCQXKUmrB
 ZV/7BeFBkbD0bxlR26sMIjYaSLTFHHtCFIYpDtjJf0mWMMegc4B41qa9vOvkdEynXIHhfGqxFlU
 8Bp8nMuQPRLh1SdLSustEWkekkyvBi8Mc8lHdcNS7xzNaqaFMzYEfBdtuK/PnQS8nUeOclge9SV
 lmYJD0I7teWek0TYvbp5Nv72BQjVitlrqtDS0uTH0Cu4AF/yHx4wVs7ygyD1FSB9bS2KwywoWo0
 wfjh8tb83GzXaE1dpYg==
X-Proofpoint-GUID: b4uwXMpFSxh-AxqDn-oMdHWrE8UEVCGO
X-Proofpoint-ORIG-GUID: pJGJ_CaiQHhrY7LIFeAQeX8FA0sr8d26
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b168e6c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=Q2mGSSjlkzDRq4e419YA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX9I0pJuudGW5u
 v61/EIqxQJBaZChkPhXCnT9SbhYNjMcXmED8hEMEW+IGi7lT5jnJKckLu3q0KUxfjcXRQubNirj
 Ni73JnlHWJCaAcbCHmVzoK/gkVa8aXQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

PCI per-device MSI domains normally remain in place after their
MSI/MSI-X vectors are freed. This allows a later allocation to reuse
the domain, but can leave firmware-managed MSI state out of sync with
the device when the vectors are disabled and re-enabled across a reset
or reconfiguration.

Commit daaa574aba6f ("powerpc/pseries/msi: Switch to
msi_create_parent_irq_domain()") moved pSeries RTAS MSI release from
the legacy msi_post_free() callback to the per-device domain's
msi_ops->msi_teardown() callback. Freeing the vectors does not normally
destroy that domain. Consequently, neither the firmware teardown nor a
subsequent msi_ops->msi_prepare() is guaranteed to run across complete
vector disable/re-enable cycles while the device remains present.

This series introduces MSI_FLAG_REMOVE_UNUSED_DOMAIN as a generic
parent-provider requirement. PCI/MSI conditionally removes the device
domain after successful vector disable or a terminal allocation failure,
while retaining the domain during retry-with-fewer-vectors attempts.
Other MSI providers are unaffected. pSeries opts in to restore RTAS MSI
resource teardown and preparation across complete vector lifecycles.

The issue was investigated while debugging missing MSI-X delivery,
NVMe timeouts and subsequent EEH recovery in a pSeries guest with
a physical NVMe device assigned through VFIO. With the series applied,
testing on Linux 7.4.0-rc5+ in QEMU/KVM pSeries using direct KVM MSI-X
completed NVMe initialization and an XFS filesystem mount. The QEMU
MSI-X shadow changes used during these tests were held in the test
configuration; the result should not be interpreted as an isolated
kernel-only A/B comparison.

The first patch provides the opt-in PCI/MSI infrastructure. The second
selects it for pSeries to match the RTAS resource lifetime to the MSI
vector lifetime.

Changes log:
v1:
  - Followed Thomas Gleixner's suggested implementation.
  - Replaced the PCI-specific flag with MSI_FLAG_REMOVE_UNUSED_DOMAIN.
  - Read the required policy from the MSI parent domain.
  - Removed the additional locked generic MSI helpers.
  - Released the MSI descriptor lock before conditional domain removal.
  - Split MSI/MSI-X allocation retry loops from terminal error cleanup.
  - Relocated the conditional removal helper next to domain management.
  - Updated device-domain lifetime documentation.
  - Validated the updated series in two pSeries VFIO configurations.

Narayana Murty N (2):
  PCI/MSI: Allow opt-in removal of unused device MSI domains
  powerpc/pseries/msi: Release RTAS MSI state with unused device domains

 arch/powerpc/platforms/pseries/msi.c |  3 +-
 drivers/pci/msi/api.c                | 16 +++--
 drivers/pci/msi/irqdomain.c          | 13 +++++
 drivers/pci/msi/msi.c                | 87 ++++++++++++++++------------
 drivers/pci/msi/msi.h                |  1 +
 include/linux/msi.h                  |  6 ++
 6 files changed, 81 insertions(+), 45 deletions(-)

-- 
2.54.0

