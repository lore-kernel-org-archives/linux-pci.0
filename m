Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651354;
	b=k2//KmOlWopN0/DSnc9dNXivWhA9PR4Td2cAIW8YpgPyeuPVSyB67LQHTG0mF5+aZH3N
	 OYdxCPjrsDyMPH6bGJ5LDCZcBAHw40snkkJsIB1/08Ny4Di2VaD1ldkra7zXzNoW/uJOy
	 +os6heBVxK/2dgGIFkDMqY6OnKvG7n+t2W8mhpZS18AcFJtc+sme8p7RNdorsvKIRR9O4
	 OLn2q+O15ObcjfmnUAFt/S1WU0RnadjyWCKx1nPmGsn2y1NrnyU3PE0NA4u6xuDDVnXjr
	 BLwzMEyxn4ui5pT3KvbHSeKJy2cp7ektQnIG8fUtnEU+cslY8NJoy7H8bRxPrv5J3HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
	b=T0F5hG0hkyBG4ft4zFvpAcJDyosNfGeACHTEyq76cElbbdKAzEnME+1cpXHinGQfvdeb
	 vM+HPYIgQg0MyEUTLNI6jMYspvOeGOaiNghxMXBPG+KS9Fu8hZvHl9ruABaDKN144wA80
	 Ht2+O1z3On/N7y6IJBki/h2TNi3xQXF+yvkWI413dFrvYGL1oQUVfy4Q8xTAEcPJUeQBT
	 ZH6Gsavls5PNhX/8p3RSvDqmYusGEszruNmrT7hO0Ve3gVA/n9WxnyELeFtC0wd3JrVI5
	 Ha2far+gUaYquDDev1ncnGUsefqIcYGtH9g6j6kXWgl1G+azmmcfG2vtdKQ8uRWETPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qd79sclx;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85FD606A33D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85FD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qd79sclx
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-49090fde23aso2628844f8f.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 05:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796651351; x=1797256151; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
        b=Qd79sclxg/ojTAoME6u6hBMZFrVUef1JZaI7hn11uUVtrl80Rb33jfJeNuST6/NYkT
         I/zqyTPgszDb4pzTudyDPJAgclxyrC0j/5PwDx1DeAJj2whbmSDbZIsT0o8P9VlufzuO
         it109pj4W036tCTp77LecEb2M7ncXXkImTlC7IyoWO+z6TlV1N49KYGWjdc4YZ+7ITUg
         pBdMawujjmFaB9gimSNNzEhguWp0rdhPCf/bAP49PCM5gDg5PiMFCFg+aiyYb1kLnHZr
         TsWXC4S0Cwo9m8PkwGCSbj5qvTb0CHwB75H5UxT1a7awXTAuGgHc2ypK+loa8ejfyZCW
         vXcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651351; x=1797256151;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
        b=lY+z4z7fpC/3+RKVWFcIstKqL0GWrKGxFOiZoZuQR8/Vcx18QihXYAt+RThaFDarJp
         Y94tjlqsDRfZYGNed4odyDJ38Q6l0t0DljkIEDZIvlR5+tDJv2g2dTgTpoSZCZd1ZOo0
         t0jR+nCBCn+SRZWGyrwMzlLasyJrx4tmas5tZCWIX651wBtP7Xw8Lrk7BY6dyuzfRuVN
         kNH+wdp1iGeLy0ENGPFy+emg3yPIIobpzKkEVtUFdDPSFIsacY5L5eWbfvOnWWEnNfPY
         SlXNB9dzBc7BlXjpZCA4FGbZOi+6X+sEArdwBw7N7TT0nudNS+Rz/0vz9HMv1NXQwWtH
         zlkA==
X-Forwarded-Encrypted: i=1; AL+hErGVM5iYt4TkLXsY/HIAMGCkESv/ZsOKQqnESe08knlzfpJzRwH7LOoGM9O6HlB95iKhT8yMWB7UX+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrZ7Z2ukUD29sIiZD7iBJnsrWouxaS41TowTqdRPSbjqSEw1vH
	PoNTAL7k+jlf64BDZJTj7XLsNioOCygQrAvV/7PDhOCRwxeB2neX1aaEzqwC9bIKZnMFSFtMNrQ
	k4AWYDEhIxVdNzWjZOA==
X-Received: from wrrm16.prod.google.com ([2002:adf:fa10:0:b0:4c5:4468:fd71])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4812:b0:48f:88ad:7b54 with SMTP id ffacd0b85a97d-4d4e5406c4fmr14406633f8f.19.1796651350007;
 Mon, 07 Dec 2026 05:49:10 -0800 (PST)
Date: Mon,  7 Dec 2026 13:49:08 +0000
In-Reply-To: <20261206193147.618146-1-dakr@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206193147.618146-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207134908.3591254-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: pci: let drivers opt in to driver_override
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, bhelgaas@google.com, kwilczynski@kernel.org, 
	alex@shazbot.org, xinmengs@nvidia.com, ojeda@kernel.org, boqun@kernel.org, 
	gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, 
	a.hindborg@kernel.org, tmgross@umich.edu, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 08:31:03PM +0100, Danilo Krummrich wrote:
> Expose SUPPORT_DRIVER_OVERRIDE on pci::Driver, defaulting to false.
>
> Commit 9472d33e3998 ("driver core: Disable driver overriding by
> default") introduced the support_driver_override flag for drivers to opt
> in to matching through driver_override.
>
> Upcoming VFIO drivers such as nova-vgpu will need this support to bind
> PCI devices through driver_override.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
