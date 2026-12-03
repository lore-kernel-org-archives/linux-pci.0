Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305229;
	b=PJXfiQghs9yyQZL0AMSr3VEy3v/xIh57T73slRqEsSgAh5lA0v7tAnsRvzuTCkQiv/QA
	 aCfxMU7EXv1baX9VyrVME/76rxaYCE1H+tPqbE+3Q0KPAfTc+/Zjo9d3y1qaMO0m1lLz/
	 5dTPTUlasnJMjH17DQSKGyyrSCjH/QoxH2jdMxxh0AMiyFjx+S9rYFXUKRKEMVUS2yYSE
	 CroIWknS+omCSyawTPghq0xEP2MNIz5iKnOx7CVHP3FqKuUfmW6R22eBbcwLFIkG/cOSD
	 Ksp6OOUxhz2Q6xkGTBYXJbS+e/en1rNNrWx0Q4+xXe4ixLUCSNiKx9yYUdU/cFycA1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305229;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=sifFPR8BCKhSO42Uk0IASWJJrhWG/K18S9tv3CwhMeY=;
	b=rIGoM+j1+4XUvAJ+lnRqBlJrlH4SnKHU6uKQ4D20Nql28FIVzqdSscLWYnYMFMZd4xr4
	 TawtGqhE8p9M1okUlsGUiNJbLWxv/qnQyb19sEcWT2eCijdk1cjADV0HbHICHAO3WSXQ+
	 N7/HjUtm8tUq+ktTTNgbj+Krxz7oWY3Yndt5U/lYwMCXN6kl73VGqK8dVGlvvje5ZUAAz
	 DVTzH4BN+oU+vdpTHA27Z/uaNffuRxvohkUXcsQpgQy6hsqH3b7afFZPb+QI50MUz3Gag
	 PXHmfM3pFw81LmPjNFCkXr+qX7MZTdcopa24PMcv/AIkJzheYF6m0+98MaLXHOE9t2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dIEdON4k;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 744E8606A33E;
	Thu,  3 Dec 2026 13:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744E8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dIEdON4k
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 035F7152B;
	Thu,  3 Dec 2026 05:40:25 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 32BA13F7D8;
	Thu,  3 Dec 2026 05:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305227; bh=8pEnTk/RkaU6G618sVSoZYn3OcACkCIPVcQaC6V60Gk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dIEdON4kQfbOwx6MCQZVNiK1j7glFN+SPRE3KNiqR7GtvByxw+nIWJC0tvafl/pmO
	 8YdaRixkps9iZJ6PiqQPwyXkxT2ZwSF1xqTPzD3TrKkADqmy5ZMtnRyIVXbjE+ROUN
	 h23tvT356k4S8IoZsALdRXY4JhgABnSFZ6VU/Hq8=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:06 +0000
Subject: [PATCH v8 01/22] ACPI: APEI: GHES: wait for RCU readers before
 unmapping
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-1-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1993;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=8pEnTk/RkaU6G618sVSoZYn3OcACkCIPVcQaC6V60Gk=;
 b=IzOTsPuuDRJ9AbZ4AiUXS4cZBUFGllByXVjmzkldDJFVRHQCLesGiCV7ylgH2FBKF3p7391WK
 /wEWZ4MwXkYC0SwoigPKtLfwlppx9g5xdI0UfXdjFZ+whavF2Pio1tL
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

ghes_has_active_errors() walks the SEA and NMI source lists under RCU
and reads the mapped error status register for each source. The
corresponding removal paths delete the source from the list, but unmap
the register before waiting for existing RCU readers.

A reader that obtained the source before list_del_rcu() can therefore
dereference the mapping after it has been released. Keep the mapping
valid until synchronize_rcu() has drained those readers.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708141859.0FA971F000E9%40smtp.kernel.org
Fixes: f2edc1fb9c81 ("ACPI: APEI: GHES: Improve ghes_notify_nmi() status check")
Fixes: b73cf7eaa6ee ("ACPI: APEI: GHES: Improve ghes_notify_sea() status check")
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 5d888c82efea..18dc77491277 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -1598,8 +1598,10 @@ static void ghes_sea_remove(struct ghes *ghes)
 	mutex_lock(&ghes_list_mutex);
 	list_del_rcu(&ghes->list);
 	mutex_unlock(&ghes_list_mutex);
-	ghes_unmap_error_status(ghes);
+
+	/* Wait for RCU readers before unmapping the error status. */
 	synchronize_rcu();
+	ghes_unmap_error_status(ghes);
 }
 #else /* CONFIG_ACPI_APEI_SEA */
 static inline int ghes_sea_add(struct ghes *ghes) { return -EINVAL; }
@@ -1660,13 +1662,12 @@ static void ghes_nmi_remove(struct ghes *ghes)
 		unregister_nmi_handler(NMI_LOCAL, "ghes");
 	mutex_unlock(&ghes_list_mutex);
 
-	ghes_unmap_error_status(ghes);
-
 	/*
 	 * To synchronize with NMI handler, ghes can only be
 	 * freed after NMI handler finishes.
 	 */
 	synchronize_rcu();
+	ghes_unmap_error_status(ghes);
 }
 #else /* CONFIG_HAVE_ACPI_APEI_NMI */
 static inline int ghes_nmi_add(struct ghes *ghes) { return -EINVAL; }

-- 
2.43.0

