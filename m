Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305285;
	b=3CNV7li2cEb0C/896PSFQDN0yM0akMMfKB98WavvvvaO45HEbVCsnFNWfJpm1QuS4M40
	 R2YcPV5HqDtGZGpoWyY2uORkggQKsBDhojMeENoFzH0R9g4oTtc+bVNgn93komj2QDCm8
	 TAuo1pRuEg7vnZA8srmZxs9eLGd3N2EoIsz3O8X+vJH5/fPOgTLqqiQ6Glp7f1QrWT292
	 e2WCkYi6UEh9pc/XLaJ17rRlVfqhbu4hG/dFYKHtYJBavSGTxFklU4x/ibl4fRBT45gkH
	 9kfOI8vGdqY4X/9FoaRPjxOe/uGFJ90tzff04Gu5Hcumifg5hACuZp8fBu/GPIzjJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305285;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=2CtFw1VeA81+7MGjoqMh8ux/NoXinUemNXM1D8qXb1M=;
	b=wfHRvGKk1nhshDtJqGHtcPDESbOqY70yjje7KY0z9o4Jn5FqDKMx/0V4xpBIC1RAfV81
	 DdtbZDT3PF44Hw+MyRwe24dvh8RFpZ9xSKtGTcq+rzVvkPP+UvdmsTmxXCIaUeoYUv5BP
	 BQa5uxtIlU89ijNaKZ40hQ/g1mDKVICWn3UXI/55K7/DbpUKWw7va4UmekiP3tO789ejQ
	 9rpXRZUH0kbrELckPEdMIG93GZMrI8+FwurNnw70lRTK7eCu1SBpBQOYdVX3QRNKuphte
	 ENjp+bruLjIpWJQYGQtgSfUccCoeRzS6yRUexAcYQHqc1vScWAFBrRtZch9W/V1fGlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oB3JlbWV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90B13606A334;
	Thu,  3 Dec 2026 13:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B13606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oB3JlbWV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3DB19169E;
	Thu,  3 Dec 2026 05:41:21 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 786113F7D8;
	Thu,  3 Dec 2026 05:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305284; bh=2pdPp/iKaGxvvRz5PHPbEcoXv6wNHZAwn6hpHHN31FE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oB3JlbWVUqcaV/SOpyyMZi1FWJKKohnjeoliFYbqAxCCYZ1yhqpSFEJTk1aCEdzGV
	 sMIahrjCnGK7GBPGoJiSHjW1QN7F9+14MFbIdqahZt3HKprGcuMSCEGVXcVnG+sFHS
	 MZvJ5COexrj1S9W7et6dorr0P39PlaaIcQJF0jFc=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:14 +0000
Subject: [PATCH v8 09/22] ACPI: APEI: GHES: allow the error status pool to
 be extended
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-9-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
 Hanjun Guo <guohanjun@huawei.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Ahmed Tiba <ahmed.tiba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
 acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-edac@vger.kernel.org, 
 linux-doc@vger.kernel.org, pawel.chmielewski@intel.com, 
 rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com, 
 Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com, 
 maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=2559;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=2pdPp/iKaGxvvRz5PHPbEcoXv6wNHZAwn6hpHHN31FE=;
 b=D2swjyGIf7TaOhjUye5YwF1jFvvXE/KWwdOnuPa6dJ4twbaVREU7lQEo8LONwD26phKL9rnvV
 l3SWruXtuoZD/IwmfXRTPvF0qwbWFyFxV3aHG3uwBYhc1jzCDyCNhdx
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

ghes_estatus_pool_init() always creates a new pool, overwriting the global
pointer. This is sufficient while GHES is its only caller, but additional
firmware-first providers need to contribute capacity to the same pool.
Concurrent initialization could also replace a pool that is already in use.

Serialize initialization, create the pool only for the first caller, and
add a separately allocated region for every caller. Destroy the pool after
an allocation failure only when it has no existing regions.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260518123939.A9E15C2BCB7%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index b38806d205ab..b48b1f56a429 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -172,6 +172,7 @@ struct ghes_vendor_record_entry {
 };
 
 static struct gen_pool *ghes_estatus_pool;
+static DEFINE_MUTEX(ghes_estatus_pool_lock);
 
 static struct ghes_estatus_cache __rcu *ghes_estatus_caches[GHES_ESTATUS_CACHES_SIZE];
 static atomic_t ghes_estatus_cache_alloced;
@@ -201,30 +202,44 @@ int ghes_estatus_pool_init(unsigned int num_ghes)
 	unsigned long addr, len;
 	int rc;
 
-	ghes_estatus_pool = gen_pool_create(GHES_ESTATUS_POOL_MIN_ALLOC_ORDER, -1);
-	if (!ghes_estatus_pool)
-		return -ENOMEM;
-
 	len = GHES_ESTATUS_CACHE_AVG_SIZE * GHES_ESTATUS_CACHE_ALLOCED_MAX;
 	len += (num_ghes * GHES_ESOURCE_PREALLOC_MAX_SIZE);
 
+	mutex_lock(&ghes_estatus_pool_lock);
+
+	if (!ghes_estatus_pool) {
+		ghes_estatus_pool = gen_pool_create(GHES_ESTATUS_POOL_MIN_ALLOC_ORDER, -1);
+		if (!ghes_estatus_pool) {
+			rc = -ENOMEM;
+			goto out_unlock;
+		}
+	}
+
 	addr = (unsigned long)vmalloc(PAGE_ALIGN(len));
-	if (!addr)
+	if (!addr) {
+		rc = -ENOMEM;
 		goto err_pool_alloc;
+	}
 
 	rc = gen_pool_add(ghes_estatus_pool, addr, PAGE_ALIGN(len), -1);
 	if (rc)
 		goto err_pool_add;
 
+	mutex_unlock(&ghes_estatus_pool_lock);
 	return 0;
 
 err_pool_add:
 	vfree((void *)addr);
 
 err_pool_alloc:
-	gen_pool_destroy(ghes_estatus_pool);
-
-	return -ENOMEM;
+	if (!gen_pool_avail(ghes_estatus_pool) &&
+	    !gen_pool_size(ghes_estatus_pool)) {
+		gen_pool_destroy(ghes_estatus_pool);
+		ghes_estatus_pool = NULL;
+	}
+out_unlock:
+	mutex_unlock(&ghes_estatus_pool_lock);
+	return rc;
 }
 
 /**

-- 
2.43.0

