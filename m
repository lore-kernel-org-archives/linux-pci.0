Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305264;
	b=O+rdHz2X7ZzF/REoEVSKQJ6Ucm47PowZItsFYCMc22ep96E24IawxV+Uj7Ay4Kdl6uX5
	 vwCHWuh0/4Zq7hqlht5q+7jFtLlRAodrMzh0mfzGXHnL6Olk/twWKBg154w7+gbOPUVqu
	 89VCKk9uOkdd00uPp5a7lKmazewF0Wd4gUpLtcIGfP/DnmSYp3YVBsyd2Z0sBHXPRIP+p
	 mRyDauEpG+kZ26m//P/wKeGOcWPH9gomtz4KK+uFv5A4RAIPcP8FEg9VDkDb+GPQ2puzK
	 VZV92bEkoclckCXw52h7Vm8MS2MOa7ZUAoJjwuJOagRrUAEAzXSd/inzTZRDdPnBvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305264;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=G4FEpsNPWS7mZbaOtiKfvuRKPgEc4+HI0hCoN4Booow=;
	b=LKrV/6ZBQlRUiUAtLDukpnvlipSJoFlqjZ7swOGFS6hbU3HScQcB+l4bB/6BFJy8XzzW
	 uGdiQIUMkKGhgfgthk0hvqkMOaqyXo/az5SHc6GXtkuh3yHCK5izyzmgNepU0NX3rkWJp
	 R/LfVSt2OsgUF4qKjo+gX3+6jac3cDLgu157ImbHl3B3w2+x+YSO0fVlX3QP9Km3hahGH
	 fNmBSVaAIrdv3yTTH3lBbTKAAV+o2pLjenf44zOVnlERyIGu7cJFo0bM0IFkfrNl96QjB
	 b5IiK0HMFrUInVGMOsNc2UaihCjywVr6s9GYxH4unB90EmSVsPHj3Po4q+IhEukKFAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZiAVjMdC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98472606A33A;
	Thu,  3 Dec 2026 13:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98472606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZiAVjMdC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5478B497;
	Thu,  3 Dec 2026 05:41:00 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8F12C3F7D8;
	Thu,  3 Dec 2026 05:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305263; bh=Lg/30SnTtQGmsJYxan+Tga+NIGxaiiwkI667Gtjqu1M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZiAVjMdCHMNw5PDsXDEhUWeA/fq7yr4Wumpvj+xwf6rHiAvHscOtJqWR9Qvt+UhFj
	 IN7DhyC23DL0wDtwbMGlYajPTEAicyhWKBbsb55SOK1AFkxlOs4a71vj36O+s/1cJx
	 5Qe4XU6kNDdytr1WMyow82Iy8Y3QJsZYrI8U8I9s=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:11 +0000
Subject: [PATCH v8 06/22] ACPI: APEI: GHES: revalidate the error status
 length after copying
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-6-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1691;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=Lg/30SnTtQGmsJYxan+Tga+NIGxaiiwkI667Gtjqu1M=;
 b=8f/0F36FJLTpMfFG5npTLk2UEAbzcIgZV4HO12E/SSMUJWp2T95ArETF0La8lluOfmABwX6Bs
 zbFyeXK6rjVDjw8DIuk+Bg+MQiOUi2M2WrEbeKtIu6CQFWXNo3lsqpr
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

GHES first reads an error status header to validate its length and size the
destination buffer, then copies the complete status block. Firmware can
change the header between those operations. If the second header reports a
larger length, cper_estatus_check() can walk beyond the copied buffer.

Recalculate the length after the full copy and reject records that are
shorter than the status header or larger than the supplied buffer.

Fixes: e00a6e3392cb ("ACPI / APEI: Split ghes_read_estatus() to allow a peek at the CPER length")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 6344bfc15a50..d4ddf3c79216 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -421,7 +421,21 @@ static int __ghes_read_estatus(struct acpi_hest_generic_status *estatus,
 			       u64 buf_paddr, enum fixed_addresses fixmap_idx,
 			       size_t buf_len)
 {
+	u32 len;
+
 	ghes_copy_tofrom_phys(estatus, buf_paddr, buf_len, 1, fixmap_idx);
+
+	len = cper_estatus_len(estatus);
+	if (len < sizeof(*estatus)) {
+		pr_warn_ratelimited(FW_WARN GHES_PFX "Truncated error status block!\n");
+		return -EIO;
+	}
+
+	if (len > buf_len) {
+		pr_warn_ratelimited(FW_WARN GHES_PFX "Invalid error status block length!\n");
+		return -EIO;
+	}
+
 	if (cper_estatus_check(estatus)) {
 		pr_warn_ratelimited(FW_WARN GHES_PFX
 				    "Failed to read error status block!\n");

-- 
2.43.0

