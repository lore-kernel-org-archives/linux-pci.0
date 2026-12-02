Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172001;
	b=pSaREUmvIpXE4uqHl6NachGtsHQo9w+18pcobWEaeJHpA4/e9YP/YwBNaKP/0lFxeUhj
	 G8Y1nvbKyUj+HRUJbuPiTBkXA0gTUHIgil9IP+bIIVi/ONK7hitlYtXX/c8vOLAPBfIY5
	 xvCE94/HbODKOXRkGstB2oo/PaPD7lCAaj8OCuBOdwe/P2a19b/VzyJYDoPy5/uYmZd06
	 2uulQPILWIj5OAGwGua56Kauo62zOMgzDhL3oNHePmGOo1GZzefg6L4qxV4wSmgKiuAcP
	 XKuwV0l0UQLCPJOQbP8rWVf5GgyXDJGXff8VMJQpiB3hltXbfUj8HIk8ea8mpvOAOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
	b=VeObZ6C5QrzuQvDvtl4PTrbW4oVRLFRsVFh+f9kYgTrezL4KqeHQ9qNIp1lpPPJOeoRC
	 uVIeUsztkgd0JUQzG4+4xg8QMXuV7iaFNVNOFO+zyaSAJ1Y9T9l4gAU4XAIQ0nh4bM9t5
	 ecPOtED4G+bZN5X8zZRYQaXUyCFIobszg2GQG4Cip7odfpZt21065FQfnErhceWLJGpDF
	 ifBSrpI7GOJrk+c97vKDKVgTexG9rPu+XUHk/rxO0SesM5gZYzYrM8zU+Wmsl3d/yxG2K
	 eXDvHhBGna8OBWMzcG0Rikxhjl9V7QiVl0ZXhz6GGaUPQAjlMsHKbto9JlcwJKuyZGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1nduNeX;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9732606A334
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 00:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9732606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1nduNeX
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86287b38a31so12240105a34.3
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 16:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172000; x=1796776800; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
        b=S1nduNeXbqoxlvQyoSvioIhZwSbEZ3Ck/A1uf4k4SwSk24veQeozLKlKp1ri92SRnj
         f2qgD/MQlZAJ9ljzYDL8r2sfwr6tgxoCDnJNKf/aclOOuKnQGVyUeGT0agDN1sGrTO1X
         3/+Wssni9LwseRmodAba/4PJ2vVAnStWzZsAiDxq+wknA5pw8/mSTs9GzDsKUumNOtPt
         oqn89Zx3X6FPi86+/+p2q/eVym6H6c4tgoL1rr+YV1PdH7YUI99SSW7vIJocD6imZV3k
         /SYlT53COqzd1wrOLFINqTjEZ6M9wbSyszVsNGq6dwOhjP7NBH3+4fpKx7WEFtmCRVR3
         isWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172000; x=1796776800;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
        b=vXpWZzvrHYXwnSe1JgbIFYP5m6YYAAmLlaSSpvexUU2z2vaC9h/K+7BWuTnu4IbYIE
         uTogEResuGCn1kUiVzgX8prz/shoIZGQ6dN0ACF8OPQt0zEeX2UqJl94IZk6QYg0ZQNe
         DEOIn3GLVx3SaZmp3Hes4WKJNdXHM87AklZ32lbpEA0Gw8xLilZUb0haQFf4JB6NAnUD
         fqK2673mQcgBohXHoyBC/HNWNBZnsSQJB3c77ReRitPBo29XNq1Ylm1y03zYgIELKJ7x
         FHdgJp6/Yh3sGu/n4tadORcCG9vmcY61V9sH5AF2P25KlXZvahsKne4jzdCdpi56OX65
         +3wQ==
X-Forwarded-Encrypted: i=1; AL+hErEtl1Opnb78xqxskM1fQxjjofdg/EV39yzVehZDqZn2gxqnNLcTIQ6eb/UgWwZgCvQKEg9HiFABuu8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ShMyn1fAwAI2x9WSsbHp9limm3n8V7cufh4KsBElReJg+n1Ii
	pnq6qRcHxbBkkcp39Lb+j8oQybb/iso78b9Yy5gXAv2EsFe3ufE6U1dHnmNLwB3b+a9uiW9NnKq
	+tmYOAvpFimbodg==
X-Received: from ioy27.prod.google.com ([2002:a05:6602:a11b:b0:9c8:85bd:e3c2])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1387:b0:4f4:b62c:a3d8 with SMTP id 5614622812f47-57a0a937f43mr44240197b6e.33.1796171999554;
 Tue, 01 Dec 2026 16:39:59 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:38 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-2-dmatlack@google.com>
Subject: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so that drivers built as modules
can register Live Update file handlers.

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
---
 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.911.g883d8bcb20-goog

