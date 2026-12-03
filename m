Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305292;
	b=AtGvaBYagDvk2ity+MDmAyAUNLDIu50O1Wb29+AkZ8N9RSOVRS5E72Uu78bgLf/xDTB5
	 bkaK+QJfyuXuAOTj3szOb4G2EziYTpQIFgD1RStOb9/URTm7aVJpxPewXag4t2sTykkij
	 /nnF/elvSBObdgSER+7+KjRPbqxCugAbkdyJQPRk5OUO5qm1kONRBMqJqw8DjutltLEbb
	 9a2rHt1fjFVgz0I9VxKh8jqCf9vOaSs/1lvOLqCyQra1TzWC4NTJU9Hm/Kf8tSq09aWMs
	 aiqpHWBheCDmvBTtxxFYYJyOcaPhij+TLI5/qUKjIVGFgk7UMpIwuWhPoKyP7ktkSuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305292;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3mOw/nSAfQiZ1BYw1V51eE+Zkq1IJUjBL4DvAzDQr8E=;
	b=qewqqUFblxoW2m5r7AW7qQqUiMI3arkcsaY6E6pfK5kcgS+T5tbCxieedyQt4/kidS3R
	 Eg5QhNclKUYIRIrvj2+xq22mgiBjDAZySW1TzNQocf0D0aMTTOABJvIj3GO4lPUOJtQcQ
	 Myu5mwYvFsLPG5oOLL6UyeNwaediq36rtaF4eolueJa2zkS/Aqf5hQAwncUnX+kVxc18r
	 4sjQTCUmsnB2qoSmRepEIOPVehjA69E7mcHgXDt2lZZ0K9qwFVxNxueJ60UmOkmlOf51G
	 N/OLsEYTgyvxsdI7y4DCeUEzgg0DRgw/CUzScpo0aKHSsSe7A6TiGDbSoLoizqVnAmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f9qEItyV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8209E606A338;
	Thu,  3 Dec 2026 13:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8209E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f9qEItyV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 396DE176A;
	Thu,  3 Dec 2026 05:41:28 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6CDFF3F7D8;
	Thu,  3 Dec 2026 05:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305291; bh=Zg5CroJ1hTJ74NQKSNoiVmjyuCYXqlICjJ12uwHqakw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=f9qEItyVJAMTk1e12TcxZi1Z7RLvnF237ljSRawbEKdhCpMNkheeeGITzBjhnBMsF
	 ZUc7QUqxGNa3BW5Daq49Eg+Luol22gaXlvUtKXEelO9s1niR/oUqDF4w39q3oTElmY
	 Hs1TtSzUFHzPQkr1/pmIXUeHLGQWTrn6VBcETjYY=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:15 +0000
Subject: [PATCH v8 10/22] ACPI: APEI: GHES: keep task work valid through
 error reporting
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-10-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1621;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=Zg5CroJ1hTJ74NQKSNoiVmjyuCYXqlICjJ12uwHqakw=;
 b=fNmePew8BAOJEttq2N0TchRCtjfqf5pOJ+qGzRCdiHA6BJWRfxZ1pJSeFmAMwnfk33/tAvnfM
 VmVhTYaCJJ/CqX3b6kuc6EmZDCYOCZ/m27s/pGOyVyVuOWtShQOOFQ5
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

memory_failure_cb() returns its task-work allocation to
ghes_estatus_pool before handling the result from memory_failure(). When
memory_failure() returns an unhandled error, the diagnostic path reads
twcb->pfn after the allocation has been returned to the pool and may have
been reused.

Keep the task-work allocation valid until result handling and diagnostic
reporting have completed. Return it to the pool through a common cleanup
path after its final use.

Fixes: c1f1fda14137 ("ACPI: APEI: handle synchronous exceptions in task work")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index b48b1f56a429..94f539f5d676 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -521,14 +521,15 @@ static void memory_failure_cb(struct callback_head *twork)
 	int ret;
 
 	ret = memory_failure(twcb->pfn, twcb->flags);
-	gen_pool_free(ghes_estatus_pool, (unsigned long)twcb, sizeof(*twcb));
-
 	if (!ret || ret == -EHWPOISON || ret == -EOPNOTSUPP)
-		return;
+		goto out;
 
 	pr_err("%#llx: Sending SIGBUS to %s:%d due to hardware memory corruption\n",
 			twcb->pfn, current->comm, task_pid_nr(current));
 	force_sig(SIGBUS);
+
+out:
+	gen_pool_free(ghes_estatus_pool, (unsigned long)twcb, sizeof(*twcb));
 }
 
 static bool ghes_do_memory_failure(u64 physical_addr, int flags)

-- 
2.43.0

