Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305271;
	b=FRDNdWjZOWCqGiDKuPdBytX8RlU/NAopFRcjGYkX4+gu0B3wPV6sY2JRee37EBjay7Ir
	 gisD1KxpCbUG6RP0wnLd11/u/j9BrBS/ryIAsECuAyJajt+I48HvwrcSvrjUkmb93enTs
	 PVxLQVOzx8cWN8rs2Pldztyl2PodlRJYRS6j5jwh7f14OzltU4VBnA8Zb/8yv9sJKuoYW
	 Tx6pzTfUNHWgC7kDCVil/rs/6ecENBCgxOWIUTaTr6EUlptPej7yDfzeyxJBzXRy7wsVA
	 FNQ/PyPqmU1Tsug/pCknkfu6B4PiZu+wN59t4YGBImysKFuu3DPbdQAhqC/Gh34/3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305271;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Z2SpmBWLPFryTEsh3C4KYWnS9hLW6KI7mx9Am1yE86M=;
	b=PLPADjWX0o/mwuu5pM0s0KuwNdwG6/3RRTX/UGEW0nqWopsTIeNCm9ab4RWQ/bruZVEM
	 sf9QNKadecOv53skCHEp0DC4STu7sAqa+yoVUcymZkOyS1/QNqMuHAhwhsIq/fkte99bL
	 KtsMxERbb6+1nUMs9INYYS4xzHH/6gCwTA8kZlwwDQ31OzSCvfRHibjxbf29KYcCoXoHL
	 3vlmRDIGGP6Zk9BDaufVQtp8oSX0uS21OUqvlLMPGQmXhBw9yGon7gVvTzQo/PbKK1p0B
	 A+nrQ6ONjdBU1gO6RfA114I2y1fArpDvzRpzHWzVtCcD0q00ZL/b2nGHhR3X9CLevcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jofXphnw;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 873EE606A681;
	Thu,  3 Dec 2026 13:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873EE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jofXphnw
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 49BE5152B;
	Thu,  3 Dec 2026 05:41:07 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 846ED3F7D8;
	Thu,  3 Dec 2026 05:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305270; bh=nPqxEA4YyBTdfkTZ9YzN8B+TH9lIpks1JaQVE/HLm04=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jofXphnw5NRJp/aqnYOilIkvDr4DDTe7vLUt1Nq1+eSW07g2mO/pegSnBTWIho1YK
	 tY1dnpxpr2m7pmzFFduqDeZmLJKiIU27qeiz7NUNqHP7WSYQ/VtezNO0GuS1Rf6jGW
	 PzxIdLEd5uFICgCOJfpwwkT70gFMo+nbTIhzorD8=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:12 +0000
Subject: [PATCH v8 07/22] ACPI: APEI: GHES: free an estatus cache entry
 when no slot is found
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-7-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1148;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=nPqxEA4YyBTdfkTZ9YzN8B+TH9lIpks1JaQVE/HLm04=;
 b=kMovu2eQ2C4RJD5nXm62zb1euKaKn5RNlV0GE6DPdPsjt1C4iIEk5uaRld1QoG2nllJprIdl+
 YIAZRS/MBdkAib4xHEh+yGvRpD2dsy3xlzSWqQjKoYH2H0t7nYjzIN9
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

ghes_estatus_cache_add() allocates a new cache entry before looking for a
slot. If every populated slot has a zero average period, the selection loop
can leave slot at -1. The unpublished entry and its allocation counter are
then leaked.

Return the entry to ghes_estatus_pool and balance the allocation counter
when no slot is selected.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260617141000.8392A1F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index d4ddf3c79216..b38806d205ab 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -1233,6 +1233,10 @@ ghes_estatus_cache_add(struct acpi_hest_generic *generic,
 		if (victim)
 			call_rcu(&unrcu_pointer(victim)->rcu,
 				 ghes_estatus_cache_rcu_free);
+	} else {
+		gen_pool_free(ghes_estatus_pool, (unsigned long)new_cache,
+			      GHES_ESTATUS_CACHE_LEN(new_cache->estatus_len));
+		atomic_dec(&ghes_estatus_cache_alloced);
 	}
 }
 

-- 
2.43.0

