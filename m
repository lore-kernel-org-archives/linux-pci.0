Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276892;
	b=YTOPXU4xz+iaKNOHjuDeiJFBqK+U8x9pHLJvju5A3Em1tThRW2WZ+oMHY3wzALiiN7pD
	 88RgDPm6WI/oZQQH6ltzjvjGIuORdq9GqqpJzBRe61GJ1LuBHZvaV/Ns6RoEmlg8rRSjV
	 urkQ76lRIHr7Yc0NSl9Ux+DkanUukFBzY7VLzkZVwkeJsfpNhVD/VD7wvnbs474gTm8gI
	 1iWh9ZghY64Lp6UYTLUxsi81toz5Dpc4e1ckBlWrwJfupsT5C2SVvIzoX7MX8NH+KUXUj
	 5YvCOiFDtSEMTxr64YwIV8AdMCMnTje8J6D4zg1cPpNppVv71KA1C7ErVpz1EuO1R+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276892;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4JSctki+kMld+xFcEUKWHZpUohVXypwvrL2wQG6r2lU=;
	b=T1HN4Rr6RZQVfB+QpgiZlAXQlz1Kq2x0sCUzK8DABUpjefPd3ciY2URmEDwZWsTkJrej
	 AKunplX/KAC0WjHTu9AD0fuHPP3VterXahBBmRyTLZkk56nTDgqxaLk69sr7wc6yvhDgI
	 3A7is1OaXynqNFkxTCQpjc74nY6WW8Vx0wymROEeJMe5xYg6LSUwglIdoMQeIUD+eJ6U6
	 qeUQNt+NXEjYeaTnk0wsZ6tvQANeDl2Lp27zuNvYUt2YSTrwX13ohHE5OYxPEOcG1PZTC
	 UGQCVULtSJuJmogtbcV9J5C+ikwSuwHPr8kZEAfIYVX94AQ8H92J2RUF3O2Ls8iI6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRq6LYo2;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481DE606A32E;
	Mon, 14 Dec 2026 19:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRq6LYo2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276893; x=1828812893;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4JSctki+kMld+xFcEUKWHZpUohVXypwvrL2wQG6r2lU=;
  b=aRq6LYo2dFhuCpANdzKLm4MIgRCERiUd36DJsiKYyIM+JQGjKPmQoYsr
   9Mq5od2B9jEkZ8jA29OsA/laU9vg/jy7Db+aXGChFEbim7gT9Fr3YjvDR
   A+ULoSXhoCiR7mR+ZJK0uH8EIgXE6ih5Z2nBd97f3Uw9A8W7oiYP3zf28
   J9P9VynrCxLr0g/ItJn2Jz8wuUQH4EjcX6HroLwwq1aLJ5WOUUK1V1bk/
   x7K690RFOXTTBt5O212i7cCqjS+jLiiv2j3LOUbFlLq9ksCnyMHgIOrtz
   +8amKh+USwgsRjEnfHs+mxl9Ux328mVJV7xx5WkKoth3So+I37kRzsv1B
   w==;
X-CSE-ConnectionGUID: 7OhRAFF7Squ/HUf/WZjx5A==
X-CSE-MsgGUID: MOW1hcjgQMiKFZ9qhqrnaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6264492"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6264492"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:34:51 -0800
X-CSE-ConnectionGUID: kfyF0mClRuCglT7I8OnpLA==
X-CSE-MsgGUID: U0c554YvSCKI+JiYQ7shew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16656003"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:34:42 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kw@linux.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	Anthony Pighin <anthony.pighin@nokia.com>,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v3 06/16] resource, kunit: Add test for releasing a resource not in the tree
Date: Mon, 14 Dec 2026 21:32:49 +0200
Message-ID: <20261214193310.1954-7-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release_resource() returns -EINVAL for a resource that has no parent
instead of dereferencing the NULL parent pointer.

Add a test that releases a resource before it is inserted into a tree,
and releases it a second time after inserting and releasing it once.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 kernel/resource_kunit.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/resource_kunit.c b/kernel/resource_kunit.c
index 9eeb2b1a85c0..c8e49f757efa 100644
--- a/kernel/resource_kunit.c
+++ b/kernel/resource_kunit.c
@@ -292,10 +292,26 @@ static void resource_test_region_intersects(struct kunit *test)
 					  IORESOURCE_SYSTEM_RAM, IORES_DESC_NONE));
 }
 
+static void resource_test_release_not_in_tree(struct kunit *test)
+{
+	struct resource root = DEFINE_RES_MEM_NAMED(0, SZ_64K, "test root");
+	struct resource res = DEFINE_RES_MEM_NAMED(0x1000, 0x100, "test res");
+
+	KUNIT_EXPECT_EQ(test, release_resource(&res), -EINVAL);
+
+	KUNIT_ASSERT_EQ(test, request_resource(&root, &res), 0);
+	KUNIT_EXPECT_EQ(test, release_resource(&res), 0);
+	KUNIT_EXPECT_NULL(test, res.parent);
+	KUNIT_EXPECT_NULL(test, root.child);
+
+	KUNIT_EXPECT_EQ(test, release_resource(&res), -EINVAL);
+}
+
 static struct kunit_case resource_test_cases[] = {
 	KUNIT_CASE(resource_test_union),
 	KUNIT_CASE(resource_test_intersection),
 	KUNIT_CASE(resource_test_region_intersects),
+	KUNIT_CASE(resource_test_release_not_in_tree),
 	{}
 };
 
-- 
2.47.3

