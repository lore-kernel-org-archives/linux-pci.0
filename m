Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902622;
	b=vIeYFl7iEMxVLHq+xcdZP11FKBpXndXfM39gtxCK6ss2vCR/xKdME3iUFC3ECWC/hAL6
	 MFP1H2yBJHlTsg+pc77aRhG6t+lBY5uCUj3gZUK0+MMVrqEJYULxRYc7dKY7fnCqGHmwt
	 VVOVRivH+vOOcu+nvzxLAHGlf5FDeN7a5+5YYTTCzE6N4JAYhxIWzQfaU97WxnHMwWYsM
	 Yfo7Wb6VMcdJK7UAYi+jzWQfTpye6Hg2N17MdsvN3BmgZ3rqNpvWdWLYtI1wnRFwgh3Ur
	 x9omuvHk/dA5N7r0H4O05A0g4B6yLBzT0KJlKVMcI1sAMW6TWhtLmc2Q/CiWFBBakbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ttWeNkWu/LRs6ElyOwn2P8ayqJUcCjYsAVS/9hbVkeI=;
	b=Kc1L9Y/YX+lTwJCnRu3/q0/graJt9He0DP8LGvO2nZGgQ9Q9a55iIQFHrhKWNHimCM9C
	 yMhpdDyl/3/hXYtFkAqOkuMGMLtmXq6219mD2E8QwJbnLD7NW9X3/7aLcY4EoMpWSj8MU
	 DTHS7/0wd/kTNQZIUvgwsPl8VXjQxwtjUIyNPGJ4K0kyjk1r+uju3B4QGqjorp8NINJn0
	 RSIw45KBjAym423JM1i6uK96+6zzo/KLgTyqYU6XIeTfJD0GtSSTIggKYdoFkNOzAwTTp
	 so+8jPOuCeL9kAAhTVaqaqgPZf0niGs+yiN+7aHPlwOQm0Go3llVRuE5xkqMyqVCbVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yQOz29q;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1EC606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 01:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yQOz29q
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-722d0f567c5so224169eaf.3
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 17:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797902621; x=1798507421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ttWeNkWu/LRs6ElyOwn2P8ayqJUcCjYsAVS/9hbVkeI=;
        b=0yQOz29qa9+ULav4EUC7StLWxlb+4697s8nJDJZVXpualZ+ASV4udDIyVB2Or+LyJT
         t1uD4RykZL2y36DrjB5ThT+puM9tX8v857/3ZgTPfgGZ9TfFLD5qZ6fhq/7H6ioKOAUs
         hMfVjvqRmSGsicsxpKXNCLT5YT8ft7mGfNEJgT1S1JF5r3d4Etbyf212xVIzf+0Y/k/d
         rWrU3DVp+uI3Rs0roROqjeJnd0srhAtm4InYa5WTXqfFv6ZnOI39dSO9Loq/fYSHa5t9
         b8JF+XRL78rlh4/cUfektGkWPAVyopAfHY94YnmPdTkrx7HOydO4cayw2X5mBDVd/5Cz
         j4hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902621; x=1798507421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ttWeNkWu/LRs6ElyOwn2P8ayqJUcCjYsAVS/9hbVkeI=;
        b=JAvsgjMZy5mpARMXfsC6z9T9IwwdCOkFSPh/IghHndUkJPK3duPzpIKp3FeJOWiuv2
         Gvb2qOMkbfdwHGlWz7/n4e3KSZkTj+0MmfKZmtX2AM1Ld3aQskmDE9i50UuAb6xy0bDa
         nOh6AkTqeWz8XYZWSQAnm7URezBY9tbB1QScPoEbmMNxryoiHiycaMhf/zhicdJLXQyo
         mBL4iRZ7MVK5v5pyYt55oZHbsffRSzbU9BxnXWTxIOPRjFixDSjwag8pyNW+yz1v1/El
         pKBNYb4EtjJF1XhVu7Ucg0iirHzgAkOfIeSxrkjcSgMZoBkq4aa2PELl1AA65B3znbZ/
         WI9g==
X-Forwarded-Encrypted: i=1; AL+hErEoy/PUhRkO7BuN07w8MHcaQDxQK2+C34edEXOP0qfHRx1i71HPYlANmAOC3xL4ncFeAyoBzM2R5uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIqb8m6SKDP1HxYBE+FGxB7AicdKgZh9VsIdfu5ufsLR7yHQ2F
	OiffzQU8nOYlEOHCSrbfWPRBG1gbvdUd4e0/ZoYDyohDbhLjbAcJOJ7LB7aQOg==
X-Gm-Gg: AZFdTZeZ0dVPbO2hg3DxAAgaBucRAfgI7Ur6/qf7HQlZPlYZATYmLAfrZk6lLcvUWUo
	tRy9rvyU+2Cz3BfM0NK0BMPS7j0pT9vUIdmX+JIB8bIuWeX7uTCcSQVubdjEP1n3lE+Tz6AXIiU
	C2fuiBPx1dfNhkp8WFJuaz8qVzAaJ6GpvZBH5lZCzAWT/k+p700zU2k2SnWuaus2rXbdibVDjlS
	kLIF94l2g1cQGcPzTzP4hIb7gcBxqmcLEyTSgqDWq5dj36twk44PwuY0+soGzTh/FlgIdG2y//3
	HmPCf8dy76HG4ruziH7So/9ekFFemg312rT+d9mLFi5bBumfLEGzaaEea2LgOhj+rCGTG4xzxmE
	TCwEXH/cQLJnV8hLsSTz4OKvHHyA3qMyIusQH4f2JJLDQ4wGXws/CiVQPob7TeBCjHdeIN5oG+O
	fKpfzgmgHO5RIwxRsHtgsmtP45a0UZJLSgeqZHn2gPXMDIIO85K3oXzErVgrKanlUFLJv4UsXfI
	1SljdbqMTwHZRXQeAe/yUlR0pxmWEEYe3dFNQ84mkOEjT9zregGs/O6CESR6dmKBOYlIrb6pWt6
	EEXuONvaweLsVzl8+nMnsLh3hM6MSmiNeHMvxZDFJtpxj7uTiZGm/jrzWCd0SjeXoq0H55un6+b
	hDcMz5zJ3GGRU7L0krV4wgZQL8wE6bJuYDwYCEHLh6M908g90Ck1z5H9AwmTMzcuH85G2e1injd
	Pqm2tFNaL6miYr
X-Received: by 2002:a05:6820:1354:b0:6f7:b0e0:63c3 with SMTP id 006d021491bc7-73ac863efa1mr476996eaf.86.1797902620690;
        Mon, 21 Dec 2026 17:23:40 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665745946fsm7717130a34.14.2026.12.21.17.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:23:40 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	xen-devel@lists.xenproject.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/pcifront: Cancel the AER work after unbinding the event channel
Date: Tue, 22 Dec 2026 01:23:33 +0000
Message-ID: <20261222012334.1125418-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

free_pdev() cancels op_work before it unbinds the event channel. A
backend event that arrives in between makes pcifront_handler_aer()
queue the work again, and the work then runs after pdev and the shared
info page have been freed.

Cancel the work after unbind_from_irqhandler(), when nothing can queue
it any more.

Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
There is no reproduction test.
xen-pcifront runs only in a Xen PV guest with a pciback backend, which
I could not set up here (QEMU's Xen emulation runs HVM guests only).

Compile-tested only: make W=1 drivers/pci/xen-pcifront.o on mainline
f0457033b41d (x86_64), no new warnings.

 drivers/pci/xen-pcifront.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/xen-pcifront.c b/drivers/pci/xen-pcifront.c
index b8f2921cc253..4f2e519945e5 100644
--- a/drivers/pci/xen-pcifront.c
+++ b/drivers/pci/xen-pcifront.c
@@ -730,11 +730,11 @@ static void free_pdev(struct pcifront_device *pdev)
 
 	pcifront_free_roots(pdev);
 
-	cancel_work_sync(&pdev->op_work);
-
 	if (pdev->irq >= 0)
 		unbind_from_irqhandler(pdev->irq, pdev);
 
+	cancel_work_sync(&pdev->op_work);
+
 	if (pdev->evtchn != INVALID_EVTCHN)
 		xenbus_free_evtchn(pdev->xdev, pdev->evtchn);
 

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.56.1

