Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640324;
	b=v0zQNLMZrvAikV0laCi9hMwc/PnNEZDgFtacn3lc0jrf1/B3/iXWa/UmvXSq6pOi6HMf
	 e6Hx7Zkg8HVOWQNO5brHGXWBMByOUD89K7+DS8j1BpBYLduUWUoLDFh9fwRsB1AOr7YKY
	 vMBpLXZKukaL4+bPXHnaYps2hORAg1oSm2bWcL8HCnh70ITH938UsR2Vjbs8v2W7lWyRT
	 8W6oACrekZ/0ppa+vOWexRo8e10VpBvqYYHc0QS1aY0TMEAXh6dOaVZ8X5eIuxZvdBjXA
	 XBRjY+IUMvOQBViTvW+JAmzz0Lm1eSjTlluGln+E5WOUbw7oT3ZKJc9F6e2tjpUgZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=egm5RAFnf69rVF56ZYdNJKx4gHocgtL1Q4fvgqzcAyo=;
	b=DSQjLrDEtpRDzdnyp5N08XhaBZgoUdFzzbmuPZhMFeDbe9APDBHFNuH7uLciGxU+NiLp
	 fAwv/unwb/mmE0YXbvfCkGr6Agxgok0vcBh09QQWTVcxea88vK+peCTiIPk9j26w5dYMq
	 Pkh8J++lBFvWKcFP6LJ7FEhMUlP0OCAP+swidDsgAdVW6YtmYsSWzpMnk75zJ7yerqp26
	 bsOoCzfZGk3eWOFI3jneuhf85oijijA5uRWKbTQf5oM4CMW+PL0s3sGbcdaBEZEzHOzQ8
	 A/Z3UMyqvborVnGBWQ61MWukTO9n3rudRelF1Go4OSYTiQ0TrSktMtKRZVI1nszVbKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avVELQtM;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD853606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 00:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD853606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avVELQtM
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1316365f8f.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640322; x=1798245122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=egm5RAFnf69rVF56ZYdNJKx4gHocgtL1Q4fvgqzcAyo=;
        b=avVELQtMQ/48lDw5Dlp5uphiztK2S/z0FMiZ67sQA2jUQNDaJj2t/vpwQx6dlV0BM8
         bXwXOKfMdOcyR6H7UFngrC129BO1v05FvDrF/n39fu6F6N/rAKUuYWX5X1sOqbaQc9wd
         IfbTfrWNYWspHcuBODrItNxkZovUIGs/jfTFG1BfJ5ckwFKhn5AJudKK8HOe7PPsjFtZ
         yPqvNqDTX+7IZhe6EqBilFy+2J83MFs6SpahxI92M9n79kE5hRa183d9nmB9ZIHj6WIx
         bX/oWtHp3/8w/t6yAl2u+GZCm6He9YttLILijPObf1HvZDpFYb643xHkRgO8+rpCtZ55
         hICw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640322; x=1798245122;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=egm5RAFnf69rVF56ZYdNJKx4gHocgtL1Q4fvgqzcAyo=;
        b=Ei59sNCP0fUZxiTOa9MUaX3UtkPTOQ5N32kFLiesfuSe23CuuDQGe5bH24V5IcWFh6
         V+OBoKkVBeK8lNdV/nVb7RkDVoK5zOV6goNMpt/3Fsd3EgAeN4pll8uyghOnVh+Yj0A8
         pfeLWqAmvTB3PB5NWKOnytRmU3lciPbmBKfFnfGmHN5Qo7RwEEy7Vm826zd9+8ts6lGc
         2M4pgxLQtZM+RiPEtgDoj7xjgzwpEZauiYDUdR5PI7xej3t4dclTTAMw40xP+ptEzQYW
         QrVnexKXKzZEPY1P4GzCDXsU6/zuzuwXJlPHFtCSKzs8ABuNxzoWFrILfFVT8gd7VJRa
         qMeQ==
X-Forwarded-Encrypted: i=1; AL+hErGw58TENJtBDfe3+zV5mhc5lEYkGqglEE3Hege5xEypK333vHdHHuFzq7ArvBckud2Lhd+zSyKzL6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+pDCS+WblvRNTZrfeZxpOlH+lScdIh7TGl8C70h76rhcstqSZ
	otXygqXCHNA6SS2ztUHCs/HE+mIL70AULPk/i9dcRfTDGzchq3q526MK
X-Gm-Gg: AZFdTZc7D7mtVopHEnFpDeqGvQK+2i+fk3LoKF3MLvJJGyZm607k6wlK2FnQXf6cHmE
	MzmY5g0rEXxUm8o+sG/OMHZrrL/sLCQf6HCfDPWBxMxdDIZ7DpV8goKSmvPgJ5XbjpwBm3CuROi
	J9+0ybDMHf0OhBOUbGSpB5S+99ZDmZMWGuXX2PrwdkEPHMfuqh55+cTbk15IluytiVhVV7pdXsI
	4Or95bcbL9rGMMO0MOd9D/SNLgBTGCge8LX6V+5WalsM9d/LIYG+A0ioTIz+JUr8MX5L5fAvTey
	sSQJGwz7CshTLVranEDn5Lh5Cu6eVblfC4iQ+txWf78eg/YpkrZ4cE4Eeua0tXonPeqaSoZEWw2
	0Tx9+ekcIZWTo8fOQsIrXH/rfFQ6MYGzv/OUle0EMsd7imxS1ik2bhFUhRqesZSOtuE1Cpp0aZu
	AWqYEt37C2gxg1ajKWLRE2koC0OmH1+zUYJ/5QkNO5x0I+vJh+3b6+IT/IBkiXDyZHe4t6JDpr8
	5TTg+aVJv3K/2F4bGdrkaPwrUeLpN1FDk/Hd1zgtCUhA+9E8q/40GHXFgzjQqa02Rw6R/GHa+H0
	Fid61BxYiLVv56GiYyhYJcObq9M8fMW4sZepFu9qfRoklG18FNixhIwrH+dK+M9iRMx66Rjm7AL
	T+h8qUZAHvrOidwUmT8LM/bw=
X-Received: by 2002:a05:600c:34d2:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bd9df4bc2cmr126072175e9.1.1797640322044;
        Fri, 18 Dec 2026 16:32:02 -0800 (PST)
Received: from andreayoga.wind3.hub ([151.76.34.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm106951195e9.1.2026.12.18.16.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:32:01 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Logan Gunthorpe <logang@deltatee.com>
Cc: Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>,
	linux-pci@vger.kernel.org
Subject: [PATCH] PCI/P2PDMA: Reset failed mmap page count before pool reuse
Date: Sat, 19 Dec 2026 01:31:48 +0100
Message-ID: <20261219003149.13259-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When vm_insert_page() fails, p2pmem_alloc_mmap() returns the page to
the genalloc pool before resetting its refcount to zero.  In between,
an mmap() through another open file of p2pmem/allocate can allocate
and map the same page with count one, which the reset then overwrites
with zero.  After that mapping is unmapped, the page never returns to
the pool and removing the device hangs in memunmap_pages().

Reset the count before gen_pool_free() makes the page available again.

Tested under QEMU/KVM with an NVMe CMB as P2P provider, using debug-only
instrumentation that forces -ENOMEM at the vm_insert_page() call site
and pauses to hold the window open: on v7.4-rc7, the second mapping's
count was reset to zero, and removing the device after munmap() hung in
memunmap_pages(); with this patch, the page returned to the pool on
munmap() and the removal completed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: 83014d82a110 ("PCI/P2PDMA: Reset page reference count when page mapping fails")
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
 drivers/pci/p2pdma.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 9e6e22542a922..ecf242b308213 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -151,14 +151,12 @@ static int p2pmem_alloc_mmap(struct file *filp, struct kobject *kobj,
 		set_page_count(page, 1);
 		ret = vm_insert_page(vma, vaddr, page);
 		if (ret) {
-			gen_pool_free(p2pdma->pool, (uintptr_t)kaddr, len);
-
 			/*
-			 * Reset the page count. We don't use put_page()
-			 * because we don't want to trigger the
-			 * p2pdma_folio_free() path.
+			 * Reset the count before the pool can hand the page out
+			 * again. put_page() would call p2pdma_folio_free().
 			 */
 			set_page_count(page, 0);
+			gen_pool_free(p2pdma->pool, (uintptr_t)kaddr, len);
 			percpu_ref_put(ref);
 			return ret;
 		}
-- 
2.53.0

