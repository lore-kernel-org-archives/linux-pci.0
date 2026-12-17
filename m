Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532418;
	b=aYBFu83I4wuF/S6/smIcQRzkNhJmD8Al5V2J9dR+QsKbawSs0w3HLb0sEutC2U9nxlRu
	 EfvTsf6yBTzEjHVQ7M8ppwMoQ0LWfVmpmVVg9wWHKLjP+rNU7Lkpf5jVRXMgcr0lh3w7i
	 hWuFJztKLUT0lkkP9UzkBhjtrMUw+bMMEYrwgt+GzxPknkEIYtvzyJIaV1yA1raV7w3VQ
	 W3hbqhmKF3cJ0GCqeztqEP+pIA70N4bXRB4iW2Gq13L850k6nt8iVcK9fts3Qttf9w6nX
	 bL3j1aws6clWllp9xI1SlzYwNns0q8WbBzKOS0ulReCAozfs/NF38K/1uBmxOPwAkiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=T6grYt3bwiUtz97eMSqrSE51Hde8XZ+WFMbrQL9gdWo=;
	b=k3Zgy49aTlrP2yfxQ80CJWg0qLDcUlGvl7GjuhJJMbH7SXEErp/d0X6mBi2g20wj3cCG
	 VpkZfE8S/wxBTEUI07c0wkyIHYvYU6KOIIbQdEjNtqHnGonBZA06gdfTS8YSolWWH0rAr
	 GxaKGdExTJPqGt/+FQ/roK5asT1IvykpbPfhZ+6/xN7cwQBrX8Ph9gh6uLUiOApYkJknw
	 /JsJXP7SHa0T4d+3SemzKs1uf/OSopcoYKeTrnZJsaQOUTj8tUwNSCwf2TPc3FS3w6VHA
	 ZasC5utirF5N3hjT660+8dAXmGXlfULDZiOuv//jbPm3FF2Ox8P/n6IRqJQ6CJ0B38A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c3clRZmP;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82241606A329
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 18:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82241606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c3clRZmP
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so10597725ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 10:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797532418; x=1798137218; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6grYt3bwiUtz97eMSqrSE51Hde8XZ+WFMbrQL9gdWo=;
        b=c3clRZmP+hcfBXoyhPZaw//qVuE01miFzCQ+qJzGGE0Sq1nGm4NQuVTMVeq6K/2VmO
         /KjGOhGDoRoZNQ6KRCkqF9cOs4Ssv4V3mvgMqgRm69/pxVBLuaFXby/Ay6nAFn+dAnkb
         UeFeLpAw+aMD+Rvw9FaocTRXSxWlot7RYrVsH0wYY0Phd+vXECvvWMt7UENXB6QE3OOS
         hhE/OxzjtNe46ZDLjjgQ9mGmqLciQhOPKo8Vb9W2VdjVa4jAP1FKosw0r2Obc25EK1pA
         jgej6daVchXZakzFLQpe2xvfThFgh9GOeaPhBG273jOfX4lyAHb5pDzE6lFh5e0+pEwK
         kRzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532418; x=1798137218;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6grYt3bwiUtz97eMSqrSE51Hde8XZ+WFMbrQL9gdWo=;
        b=hIhdummJfOQWMCt2XWPLs6CVHjbpCxGN6j6NXwACnRDC0FIlWH+dBLdOqmq4potZfa
         Fx4dK6ufZv2u+MMKX2BSqim8o6gQMOjjDEoSVTQgYMN7At7HHriIEMEwfUFMqHk6FxoK
         mJZuyeklEGIgaRhXPvxpMxuv2X/nYa/dyJRZK7zjcUroPqu71tvDaBkDZ55/R1rsgtWY
         Vs/9wm6sT4DyUdFeI4GOXxsykJ6a9PDs/yfV+CxbAUHxbXW08/N1tRMPVyB8JpIEINLR
         bMD0rWIuS5MSshEKWhmtQ0Oho35dTbYb30f3zdip+4sUqwXyIwJLpRmw2iLQlGqiMl3o
         9meA==
X-Forwarded-Encrypted: i=1; AL+hErEdzWZ/JB6Q/JZPfGp5WvZNRAjVUCDIS15hparxeaqGj/NUrnAFBJIZWZoVtkBUlrHbRIkE7L1Pnq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn1LVqLCb163nN38UWarWULzTOgG4//W1tLCysgWsuGlhhcF5k
	trmL5a/NmIIbTabYV2Ynq4oWN3ts1gf3aQ5gDnwKWzqUGqS0aaEDEk67zPBDPXdXt9fN563YYAx
	BH4zBKAEBz9u5VMfgNM/KTKURJNFJfrp26w==
X-Received: from plbml8.prod.google.com ([2002:a17:903:34c8:b0:2e9:4bb7:2719])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:252:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f548a01eabmr21073605ad.23.1797532417615;
 Thu, 17 Dec 2026 10:33:37 -0800 (PST)
Date: Thu, 17 Dec 2026 18:33:36 +0000
In-Reply-To: <20261217082106.2056676-1-runyu.xiao@seu.edu.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214055035.643728-1-runyu.xiao@seu.edu.cn> <20261217082106.2056676-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217183337.1294062-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI: shpchp: Fix poll timer teardown and cleanup ordering
From: Priyank Rathod <rathodpriyank@google.com>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>, 
	Ziwen Wang <ziwenwang@seu.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Runyu,

On Thu, 17 Dec 2026 17:21:06 +0900, Runyu Xiao wrote:
> Snapshot ctrl->poll_mode in shpc_init(), mark ctrl->releasing before
> cleanup_slots(ctrl) with timer_shutdown_sync() in poll mode or
> synchronize_irq() in interrupt mode, and skip slot event dispatch in
> shpc_isr() while ctrl->releasing is set so CMD_INTR_PENDING wakeups and
> RW1C slot status clears still function until cleanup_slots() completes,
> then mask global/command interrupts and free the IRQ.

The ctrl->poll_mode snapshot and keeping interrupts alive across
cleanup_slots() make sense, though cleanup_slots() still looks racy
during drain:

- list_del(&slot->slot_list) runs before destroy_workqueue(slot->wq)
  and pci_hp_deregister(), so a draining remove_board() can hit NULL in
  shpchp_find_slot() and dereference p_slot->is_a_board.
- cancel_delayed_work(&slot->work) is non-sync and runs before
  destroy_workqueue(slot->wq), so an already-queued INT_BUTTON_PRESS
  item running during drain can re-arm the 5s slot->work timer right
  before slot->wq and slot are freed.
- Masking SLOT_REG(i) before timer_shutdown_sync()/synchronize_irq()
  can also race with shpc_isr() doing a read-modify-write on SLOT_REG.

Thanks,
Priyank
