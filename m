Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305299;
	b=WUoVXiGokLclvBP9m+chliAYknXdBUS+cExB0Y1kdCf2mrhnFqvlqPCUxDT4r2de8RL8
	 QDMrfhhnEz7LrvA8TuzFQ8fpQ7KsdG8YRVBxUxvHHHuntLGl4o0gDvUbzjKvaW3yWz1ES
	 132kcRSk9arZ/n9j7TWK2tpyYHP1BVa6v/5VYzvwfcmsO1/joz87OJ2dDDD0ESbVsfgWu
	 TIhve0gbQzNziwONfE3GvNmkXbmqtFWgY4hdQpKSml3rUGDWOxlyRWBHzg+39+ZokpMA5
	 rB8Ze9Sw2hHsVYiECFm626UMdu95ADHMQqDXgRAGOs2mGohSWbmSALyXNSbXLnhR3Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305299;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=WPD682wJaRAjAv9fRGJT1iiWtNRAbB2cKw2/CkCfeIo=;
	b=ecDxTTYQtNUwd8pnl43b/PXjvoPzv4dEkKDoMeQsvKOEBe7nKhrB3EYKlaIaCzMPz/0I
	 Tu2rkAAMo+lRCp6I7R7glmFYRQfdOdyEeY3iOi8jQq+OSqvo9/KHG4n4+SdSIrn+Sriw5
	 DBcdStgdGn1sQ4XkV7saCQfIyhxZIjm5G0Q9740kSlVClpUbt30g8bfh+rQMjUCvXUM5A
	 yNJGKpKlV6ChLZZiD8uDbHOYFHD44CCbk7zTJ/vJ37t+ZTEtZkvC43h8T7s3sHP8WSpfM
	 ksh5dYIghkFYzTxUjeaY5AxZBx+P0D969l/qxfBrQaRRm+QvehnCFiliA9RbfXTNipA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mq77vrSW;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFF97606A32D;
	Thu,  3 Dec 2026 13:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mq77vrSW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 45B07497;
	Thu,  3 Dec 2026 05:41:35 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 67E823F7D8;
	Thu,  3 Dec 2026 05:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305298; bh=fHJWKvQLxI4LTMwFRqJHShofLPCAz6Q8KuvdSs4tvrA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mq77vrSWCn1oois3bqkwU3v4DEcl9yE47i3jS+IshALSrdQz/c/iNwFvU0+RK8Bw8
	 Vn1uG1gn1wtdWPD6mOl8EsybeMHVfsfq1ZYlNJVkt67Q51kVS9k8s6Fj8bfAryuSg6
	 +5C9QrfX5lWxIU/y0Swg1d4YWQzu5zlNKbw0obWE=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:16 +0000
Subject: [PATCH v8 11/22] ACPI: APEI: GHES: reset FRU metadata for each
 CPER section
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-11-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1273;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=fHJWKvQLxI4LTMwFRqJHShofLPCAz6Q8KuvdSs4tvrA=;
 b=W9guraVuJ3TD5dEfpkB3KqcLfhil/7vQ93BVYjzb83lXTZiRypgBga9dXjYIf7IaoWTaFCSFj
 nIcP9xLm3JPAmTVAmC/g5JtNQRtUsfdu09wuINciLHeoyf4j9HvwElz
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

ghes_do_proc() initializes the FRU ID and text only once before walking
all sections in an error status block. A section without FRU validation
bits therefore inherits metadata from an earlier section and reports the
wrong FRU through the non-standard event tracepoint.

Reset both values at the start of every section before applying the
validation bits from the current section.

Fixes: 297b64c74385 ("ras: acpi / apei: generate trace event for unrecognized CPER section")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 94f539f5d676..84a8b7ee911f 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -998,6 +998,9 @@ static void ghes_do_proc(struct ghes *ghes,
 	apei_estatus_for_each_section(estatus, gdata) {
 		sec_type = (guid_t *)gdata->section_type;
 		sec_sev = ghes_severity(gdata->error_severity);
+		fru_id = &guid_null;
+		fru_text = "";
+
 		if (gdata->validation_bits & CPER_SEC_VALID_FRU_ID)
 			fru_id = (guid_t *)gdata->fru_id;
 

-- 
2.43.0

