Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673393;
	b=EhZZIR7xPpWcK4b00dR8XcEh+5i58OUDHyNIo672uljrWrRgI12tEZBm3Bknwf/Qtk4P
	 8/7d1XJzHZPuH7+F2gXXNadhnxDCrJ8b7tCYm8y+eAraoi/J0Q0id7sRQHPf5zhG/MGVe
	 wd8DpTNKRYisBqIbNSBMzZ3RhH3L+y2D+CXjY7JbRhw0EejE8EV1ZxUQ4N2z39Y8BTMZy
	 g32v0uj6SY+qV3q+IlgmYPF9McOdxC89TuGovZWg+G9C5NkQi8oQtzRvlyF8/Dwz8+/pX
	 JnlxbK/OICnOjZbaL6LfG8KKQs6bEn1Epg0HQI/yqq3cJRWdmlj/3FiMkDtRkuJMkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673393;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 User-Agent:X-Scanned-By;
	bh=deB4PyV+l8ZilXzTLJPR6WCExo5fW4qeDEwAPQMSEnc=;
	b=zIT85CvDj6ZbG/FZZcPUXI+7bRzeSqNCAClfzCuDLNiN5rykubRhFC2mW7+jWXisb9N2
	 LL0kxCyvlewdSvTTz8nUGjMC2maVIxTyjMjDBox8padR0CHkau4lZYdZTUg0mzhBxbA1P
	 u9r7Glok2K8e3m0nC6v+jHAlKVSNs0TuzFMMCbDdBW+Y1Ua+HuQmhWKyHU8HJhC8q4QPk
	 rEXE54ANTLVUeMHpcpRGrYv/H2j8APjJ8qvf+cWEip2MUy2lNX9Z9QnB8lRCgFglszgWc
	 nIlITVj2qOTPb76E0qPO3tsiFfeL//u3i5fGmdWC5reBAGHYuCihFKm7uFvXcaZpPcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hK+91eSV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794BB606A31C
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 19:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794BB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hK+91eSV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796673391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=deB4PyV+l8ZilXzTLJPR6WCExo5fW4qeDEwAPQMSEnc=;
	b=hK+91eSVw6UJTY5AuaR3OaJURIZlHffRt83HKDS0OiVFQRyinZ/BZZYDpNNIFatx6ODtIa
	3Br6/rJ1L/vR1MINtaxc/DgZ9LeFiN0ucYqDn/Hy/GL/wln4rX9P3QMuQlFueomK0zv3Qe
	UV3pIByEvEWIS2Qd80WnHAKFnwLY9sM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-193-_7C4O6OhNrGdI2odBADrcw-1; Mon,
 7 Dec 2026 19:56:29 +0000
X-MC-Unique: _7C4O6OhNrGdI2odBADrcw-1
X-Mimecast-MFC-AGG-ID: _7C4O6OhNrGdI2odBADrcw_1796673388
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D59E81977405;
	Mon,  7 Dec 2026 19:56:27 +0000 (UTC)
Received: from arozansk-thinkpadp1gen8.ibmlowe.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2BD72300039A;
	Mon,  7 Dec 2026 19:56:27 +0000 (UTC)
Received: by arozansk-thinkpadp1gen8.ibmlowe.csb (Postfix, from userid 10668)
	id C31DD254163; Mon, 07 Dec 2026 14:56:25 -0500 (EST)
Date: Mon, 7 Dec 2026 14:56:25 -0500
From: Aristeu Rozanski <aris@redhat.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Michal Tesar <mtesar@redhat.com>
Subject: [PATCH] pcie: increase link retraining timeout
Message-ID: <69d2946e-3821-4729-98fa-28cca3012763@work>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

When DLLLA polling was added to pcie_retrain_link() in 680e9c47a2293,
the algorithm was similar but not exactly the same: in the
pcie_wait_for_link_delay(), the loop would run exactly a hundred times
with a 10ms delay. That effectively took longer than 1000ms because it
didn't account for everything else in the loop. The pcie_retrain_link()
on the other hand uses time_after() to determine when to stop, which
will take in account everything, along with faster polling (less chance
to get a ~10ms round up).

This slight reduction of time retraining the link affects Broadcom
BCM57414 (OCP 3.0) cards after hotplug. On our tests, it uses ~1150ms
average total to initialize, which isn't enough anymore with exact
1000ms.

This patch bumps the timeout to 1200ms to compensate the loss.

Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Maciej W. Rozycki <macro@orcam.me.uk>
Cc: Michal Tesar <mtesar@redhat.com>
Co-developed-by: Michal Tesar <mtesar@redhat.com>
Signed-off-by: Aristeu Rozanski <aris@redhat.com>
---
 pci/RHEL-295734/rhel9/linus/drivers/pci/pci.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/pci/pci.h	2026-12-07 13:48:54.875185219 -0500
+++ b/drivers/pci/pci.h	2026-12-07 13:49:08.407101011 -0500
@@ -20,7 +20,7 @@ /* Number of possible devfns: 0.0 to 1f.
 
 #define PCI_VSEC_ID_INTEL_TBT	0x1234	/* Thunderbolt */
 
-#define PCIE_LINK_RETRAIN_TIMEOUT_MS	1000
+#define PCIE_LINK_RETRAIN_TIMEOUT_MS	1200
 
 /*
  * Power stable to PERST# inactive.

-- 
Aristeu

