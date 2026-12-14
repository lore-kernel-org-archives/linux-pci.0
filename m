Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273019;
	b=WQWIi/rSQ97kdw+tRBgbiqWzZDbgGZRkKwRhhAV5xT5CTRDNzlqFum3/p08l4rJFmEWL
	 kLBa7m9s9AdSKZCIgY5CufyZcQE29g/bl/F7EUZkeiI1kpUmujiBONz4y5PJiIv0p4Nlm
	 RSl1b3n7k1DA2DGZQhxA+qeDWYlu8+oNJVU4QWvMix7dR71TFjewx8dbax/Bnhuu3r3Rt
	 GrTcEDV/d3Z3JyeGE3BpUNs2SECOEcC5pz2gdjmad/PBjswEwwphDb5efJfEr/B0i6VpQ
	 CSRXM3qSOqolXjhq0tNf8FVgeEmotnnLJjSoHD/430Jj+L9ERhUvpAfi8BPmIA2a/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
	b=PnWArjLeUvl2jL4TZPyiLugQaD5iYOd0joJ+ms0XXFkAJRfH1gAziT7YGVHNn8m/11MQ
	 8DXeM8XPhvBE6VGkeW/DhkCmi33LLsW8jgMMRChmAALoZSgi2Sgl0zEAKSHz2YyrFTjX+
	 MpLgryzmSDR8V76vc6oooAUbns/s6H92W8LfcfpC1nfqLJGqUD5wqGT1tYcH8yCYYxbRK
	 08Uq/61p6WqLe2JAHE7HYiUNpeDddb09BvaCpDgDmoCGzfq+JDFUFaNpt7ogsrDVjQ7o+
	 CPMFEDLj8xogfO0/cmeXBf4uPZfSn+DivB1ngQEvnV/ivJWKs/F1JY1VAUwfilqOJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PT88dnF9;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221A8606A33A
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221A8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PT88dnF9
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-458326d2d9aso3813872fac.2
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273018; x=1797877818; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
        b=PT88dnF9Bm/DkRPrdR8a+rSqgv6JBuX0gXNIXjYsGH6DZ/OkGCb0rcg+3Ew8VXEUO5
         EsqweNCPqJr4P6zR0xtUKkKdsFxU4cHT0rlQdwqKn0m7Eh2Sy6soUqcVvx3KSTx8SlrF
         IJMXgfGyQdXJorhW2e7dhdecFKPv2ESxDH7lv1YB1yUAkZQkXJKiXx2nzY7dts8lpq+M
         Xsi1QVPvxSViWv8QBvzXdwisoPEqSuGvLFlBcRMolnCQpnePT5JkyXGQf1Y4gol99jpp
         yuGycYdEUp6HmXd0JwjphOrjaJoEDCA1pjPv7tO0kcvoCNNmXLcuzeXKRBqoK/r3bs5y
         2Pfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273018; x=1797877818;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
        b=RBitLU1YEGwEqjmOM5dZh6BTG/HrxPimUOMBCo1OFL/wxxPkgkGKhXWQ2jN3kmwmzc
         V+SwCn51ks02pLSCnQScXq9VdLKubUGx5O8a56B49CiCqs0axwEcaJKcVAGq+aPCE+fC
         7AqoBUIwS5Vbomutx0TkaMdBQdkyX/s9oG5pR1SYjqklQYMLSehZ58p6Jk37ad5JEota
         /KaPZpOBzA7JbC7PIx4WjKvk6pg0MsFd1toRCuRYeJjsPzitpZyuNuyo+sNxe1mFgO6u
         fECV9ZePiYzLCmaUAMJ0/Ot3isUe+NsaU1d6wbBKR7MouUCusnwoAR+i8yNVti2cjYjY
         kKhQ==
X-Forwarded-Encrypted: i=1; AL+hErFh0rfP+6yj0xfkSEV5J5J5SFGZCKb417hzrUWSirsAJdIxXZC+lxy46C8nQIUf9hEvLeOYtU1RDvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jKeAmgSFAum2X+N705+czSlwgF/pB8KrYjlNb2aYfhtv5s0No
	EsyYvgaG0zPXCKcVrKxE8pcm76Jn4c38ZfZLKNnW9Jytx6LwdkKtU7iFgFrqwkiH94Qzeyiwu5K
	UiVWtUoMwWJfaJQ==
X-Received: from iobgl19.prod.google.com ([2002:a05:6602:4f13:b0:9ea:45a0:994])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:859c:10b0:71d:88e8:ca27 with SMTP id 006d021491bc7-71d88e8d393mr48162eaf.81.1797273017959;
 Mon, 14 Dec 2026 10:30:17 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:20 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-2-dmatlack@google.com>
Subject: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so that drivers built as modules
can register Live Update file handlers.

Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
This patch is also included in the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports to register
their file handlers when built as modules. It can be dropped from
whichever series is merged second.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@google.com/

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
2.56.1.987.g2ec0ab4260-goog

