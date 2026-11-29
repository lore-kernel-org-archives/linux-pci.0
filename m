Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987572;
	b=iPieE1UHCcAnG/e3BN4RiMvyNzYHC2Yk9PDa0sOtXFDpArE9pv+cRyPgAZe30dGJDnL1
	 Ko0egaE3URJOjjO87ao9Pam+jGrbEOv3VJxWsDSYxoO6VaardxAQlQcxqlfB08O2PWshU
	 A5IZ6l/tRg9tt52clHW6cOSIiMJur6zWDLsxqV1QdCoj5FOL4DAzlK8pILq6yVYRWBxI/
	 yn5Zoxp1d2dRj8JPrpMb7scXgeygeQZF1aiA/RS9HWSCuYZe9H19r+SNzaN9cXVofNd8C
	 r5ZIrjT8yCRI4HrpJSt3ICcviUk0tYXlDsauxDugOi/VL/H7YMMRSZm6UV6TFBwJtig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987572;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fw3CQ722yyq6IDsy5f7JgEBK2rq8sGHgLw97QKBqOFc=;
	b=O0wTGviI67LFsqhi2Bijvm+l2TVjbFHK3f8+XL7ATjw1LCEtARWFes7JmDz/+LSUuyQb
	 /DcaDUGVr+aJ3R5gID56fEbk3PhKh9j+ipPznkESyAaw5qwwsagiTmBbUb++o/N6yCUUd
	 vENK0S71qcH7ZnfgZuweMHjI2/LGwFIzXA3i82G7UIot/sTFzk3nSecj6SC1mkloH01Of
	 zOpJzdiBAxhKmhzVhoXg8GuzITQCqEoZB2wrEhZotiDpupOlfCgvqckbfPzTzWkIQ3Zl+
	 5ryWEO6pQpAWOfeD9pyxRlCf6K+twxRqrmHKBQHfi6XclPEM22NV/KF7PFLeoFnhEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CaDgeq7t;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFEDB606A31C;
	Sun, 29 Nov 2026 21:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEDB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CaDgeq7t
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3EEC71575;
	Sun, 29 Nov 2026 13:26:08 -0800 (PST)
Received: from e132961.arm.com (unknown [10.57.20.103])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 46B703F86F;
	Sun, 29 Nov 2026 13:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795987571; bh=uKtf/aVVmvDYPvHZOOqCQJJGMRHfDHJj0/dEGpuv620=;
	h=From:To:Cc:Subject:Date:From;
	b=CaDgeq7tOQQerR+ODksrlyta+AjzLGqQSCjSlC95hck6eClFVgyy81kGJFUXXCQJg
	 BRh/i3ie2NcnFmJ7pCl3iGRYAz0bgxoEeIzU9isWk0cfpXlyo9N/Ixn9Pjtn7CWg1b
	 dLVSLlLcw5KOKhoM5YnSKo7Ln25d/Kp+qzLUGAhs=
From: Rama Krishna Katta <ramakrishna.katta@arm.com>
To: mj@ucw.cz
Cc: linux-pci@vger.kernel.org,
	linux-cxl@vger.kernel.org
Subject: [PATCH pciutils] lspci: Avoid fetching DOE mailbox registers
Date: Sun, 29 Nov 2026 21:25:57 +0000
Message-Id: <20261129212557.3580322-1-ramakrishna.katta@arm.com>
X-Mailer: git-send-email 2.34.1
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

The DOE extended capability decoder fetches 0x14 bytes starting
at PCI_DOE_CAP, which includes the DOE Write Data Mailbox and
Read Data Mailbox registers.

Reading the Read Data Mailbox while Data Object Ready is clear
can set the DOE Error bit and interfere with subsequent
kernel-managed DOE transactions.

Reduce the fetch length from 0x14 to 0x0c to cover only the
DOE Capability, Control and Status registers.

This preserves the existing lspci output while avoiding
unnecessary accesses to the DOE mailbox registers.

Signed-off-by: Rama Krishna Katta <ramakrishna.katta@arm.com>
---
 ls-ecaps.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ls-ecaps.c b/ls-ecaps.c
index 0908bb9..02951d5 100644
--- a/ls-ecaps.c
+++ b/ls-ecaps.c
@@ -1669,7 +1669,7 @@ cap_doe(struct device *d, int where)
   if (verbose < 2)
     return;
 
-  if (!config_fetch(d, where + PCI_DOE_CAP, 0x14))
+  if (!config_fetch(d, where + PCI_DOE_CAP, 0x0c))
     {
       printf("\t\t<unreadable>\n");
       return;
-- 
2.34.1

