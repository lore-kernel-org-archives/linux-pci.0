Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969305;
	b=m7Oaw2ww6lzB+xyiDa7EuuJp3hrtmp9BE29W3bEsrhdE0q00MBw8ZYJC0GVVcf4p9ZgN
	 KFPPcPL992uW8KNDyM9vKbPzORaG8bP5nwIILvzjbx4NaABcIMywXHJOYsp10UL9m9IhI
	 G3PB49JnWgzvPZt7wZLJfFmjNEq9zaQT3hqXlUf78WSKGGCG2BLtxrJHO+FkGPF6ON7VQ
	 mJaoKkGakV/dnIgW/nJU6mfwFez1dvgFT9L55iqjOV5JHZZqDX2Evryg82J7wC9Dbc0wS
	 /5YTVbENKs+EYzq/5cfOs8F2yE9MbD8jNiwtDSsntgCSBO5OUfqesKDQ2nMKxp3tWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YB4sKkxuP04808R5ZGEN/1dQnpD+eJ0ueM7+S/JY270=;
	b=2+ZdCqMNcxlGoVxZdnzwLWwRyuo23Hx+wi6dvyY5vuTFAjOkFL71TeXJ8zkueUVwLv1g
	 s1L/AMkJAX2OvxxlTQ5dr/TzeDCJW4QtiGICmPWEgASoTzuOPYrxxLU1biQMOOR5L3vjn
	 7tcFNLzFVQKj3Fkm31zK4OblO0rQ8mpDAgA8DQ/J0chORlzOTXnUM2Q2mnAy0B8r3ZMCe
	 uL/IQtgvMUIdEkN1p94glHU8VJSAfZ7BQHs7EQRIQC26hKnK//Qbj55KGqAzMnnvq7yee
	 gx2HddByDQIfiwJS5kf8zwcDYkNpugo9BAXNHn6UGfqsDVPsFMz0KIVc3z45M61y3Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YF7tbSoY;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDC6606A33B
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 19:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDC6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YF7tbSoY
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-5166360936bso1360867fac.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 11:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797969304; x=1798574104; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YB4sKkxuP04808R5ZGEN/1dQnpD+eJ0ueM7+S/JY270=;
        b=YF7tbSoY1ffQ2Q00aWtSSPHHbtyi7246Da8YP3jueGVcIXH1Ft4h+9vzJaHUQmntUC
         yGyhlAB4OpVkEYrF6SBkUxMkGdrcs0tSmVppLHpSD7Sn6EKszp8umc8/YzVH7v7F+q26
         o65XN8D4ATP2GFGWbbaxWCuuT2+Wp98PnJWexYHaqbWQfDROhqqCTzEOgFqe05r2BqOV
         LaDFdx/qThcwChy7aNVi0f7hRY6Beqfj9joyaDvLSDn/QpFMAmmLD3h/kdA1BO5g81mN
         1nbQGCx9uqZ1fKcAgUKbZ8KiQMNJ6r4E4XVOMs4G/0C4zeBCVDv41pRZq353Iids+Ywz
         nKCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969304; x=1798574104;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YB4sKkxuP04808R5ZGEN/1dQnpD+eJ0ueM7+S/JY270=;
        b=mOoFKFm0Afl1Gd0RrMbfj698lfSXUSywGOdLe5AF60UOxhu49fsTeU+MIfjaZK+BBE
         NaZgpk/0mOSBmww4nux4Y3lu+Zprr0XjgWL7zEMUSpPWG2rRQ9/eb9JArr8Rm6d+c/g1
         nT3OjBB7q/ADAeZeU23LA61uFTbQkjpLFDIBUcEGO9vV6xEtmLWgUAy+Ny/oUvUQY+63
         fzby1CkAgD4BBt8DLXh9xtWDq1yRcgDdOiLk8I/Fxl0R+p0bVYARV10Ptg7gIno3qo1t
         X50ZiMhK2Hp0LLquwJ7kw6a2x5Kp1T9zBsDHwY1oX0u7r5dh9caNV+JVy5qalvysu3ho
         vTtw==
X-Forwarded-Encrypted: i=1; AL+hErG6MvzFqOCCYLvwt53UQGZmhUdMvk5j+P3Dh+h5w8QzdlHrhsh9K+S6X59j2i5XFFOyLu3gZj87huk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyChgoxyZwfMdSfTWyIL9Kq/vviqCQ+rCaSfrfHywGL6peIWTu
	JjK5uIl4w768teY+9umQ5Qp5j5ZPbAR4T1+dh74CXNGhoZ//ZGKSiRHni5pi1fMofb2pp5xF7k7
	gwJ7Dtt0yIpmeq/fb3LubM70mH9enJnI0bg==
X-Received: from ioo12-n1.prod.google.com ([2002:a05:6602:864c:10b0:9b4:c92a:b174])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:538a:b0:587:8a9:4662 with SMTP id 5614622812f47-589a2728064mr2869806b6e.12.1797969304072;
 Tue, 22 Dec 2026 11:55:04 -0800 (PST)
Date: Tue, 22 Dec 2026 19:55:03 +0000
In-Reply-To: <20261221130417.85432-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221130417.85432-1-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222195503.423678-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: pciehp: Fix deadlock between reset_lock and pci_rescan_remove_lock
From: Priyank Rathod <rathodpriyank@google.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Alex Williamson <alex.williamson@redhat.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Jia,

+1 on Sashiko's finding.

Dropping reset_lock in pciehp_unconfigure_device() also lets a
concurrent pciehp_reset_slot() trigger a DLLSC event during
POWEROFF_STATE that re-enables the slot once ctrl->state hits OFF_STATE.
Meanwhile, aer_root_reset() / pci_try_reset_bridge() don't hold
pci_rescan_remove_lock, so once parent->devices is empty they can skip
waiting in pci_bridge_wait_for_secondary_bus() right before the
PCI_COMMAND quiesce.

Thanks,
Priyank
