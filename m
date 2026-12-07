Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678518;
	b=U8K7ifzzRkHOFQtarMBsq5VYwqGfhX2LKhZnvDUdTTaiWof+WhjtDlrPIZpw37ey9ojh
	 PeV5ZS63KoSPMe0lDPfG+3lrc4PxFOvpCjN2Jmg4uYMttfBDAAU+XnQkWHBF2OWgu+7Dv
	 kvTmUEweYSeBGPkz+7EOjUN0kZm49uhDsPKtlHWlIKrMELjK2S4I3vtJ8hxUjweJz536L
	 V1Qp7ovvkIXVeQyDR8DGf51hPEP4fQ5cZ5/Qs06hpJ7ut6LY3LoibOV5v2tGbRaruSmmI
	 dVelZJLu6ZKPunivh3EEh/wHfzRG9vvVvJR9zTbWxOEqNknyyfp+sT5ltkcd+7jnUrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
	b=NxRGx1WhKuloFAaw99Tg8n0gN+oqi6zIOktoUxws4Sro0vFqYhVbKPVDTF2NPi3cEuXJ
	 UAzqGPuxfLEe64jFwCI8of8ZrIPb2CfXk0XfGYuntmqAX6hoNMl6fJsc6pumGh9mBu32F
	 IMhYYtSy6bXBIKSo9BjvtDrsG5keBkZvcH7b8vva5l7FToowfZirCKrYyhOsjmNTU4t/F
	 HEoI33hE8hneQ25EsSfh9F3ABtvnfYvpxTd8MaKs6557EACi5fFre6Bdjpn0nIXrbP3km
	 fvlhs9FAHPZuycG+bsuU8eBoG6SQ6fpwS4OlcMi9sd80+AY/aVW+RfTrRZmaRsbQVnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Gt06NAqn;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E1C606A32F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 21:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E1C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Gt06NAqn
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so5005498a12.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 13:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796678515; x=1797283315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
        b=Gt06NAqnvCr8WaXyNzj439BZQd/IFSv6Ouo6J5xhPisuZWeukL+W1vADIxHUNbaaOe
         v1nZAUAOh5M3SERZgg2tuWIJU5/v8xeIeUbpBgOFprqD6wta0mgouWtO/N/kX1N0emD4
         JEMZ/N4TzH+cc09YNTuWqPdiVb37r2Z/sxjN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678515; x=1797283315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
        b=jopDmCYUrz1yIBwGPeZc9T/DIIOqO7AHp/OSP2M8RQ4vfngUc8dYaM8IPSiRf0Pke/
         ASCWZNqQMCi4/IBteYm6LebnkB43dY2SMKTRFadwrbfXK/M8Ipba3Pxm3MpJVdSqarV5
         aczjE6BmWAIfqGu29hALjCk+L9ghOlwGzQKIkDuPLwvpCXAce/LlOmN9najdsWm3EIMt
         GoDeGwWZGDU6B1xWAU3sZMjfbGfDdf6GS1nXYdeM6908KcLBeQbna/uZFSAfePlLpRvs
         aEqRZPEw2Tzf5bNjuhHhgPtOs6JlKGRmq2OeNXKZMXzRsFL7ktzdBy1ZWCvROQ9EncAj
         RyKg==
X-Forwarded-Encrypted: i=1; AL+hErEVxnH3YO3EE88cCD5U+563hKYNSF+0g6J6p7bAfweJacTUEKw29AxDBt6AgPpdRwAvQEyFHGCnzx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRr4KuDHS/LohXT64BKIiluUGyMSnRlFNF+iJDFLkm5IJR1TY4
	HXMYyGLCJLCk6qbBTvxa7Lbtbp7YCbaXry/YFxHwZL2+up4Wwfz0bVOtctlDW0yDT7O5pWuZAQk
	7lfnFhTY=
X-Gm-Gg: AZFdTZf/tEVzLC6powLCfmnU//2jzaKGrEIUZAM0Ufu6Asx6wL7l/OTFhqDk5XR8OpJ
	oXV1v7U80WE5M3lZEDg8sSJqqt9RepYOzwl46sS45vXfkW8bLpFmGwLB3MV9heNjG1sM3YWWtZR
	ZR/H1lQObxkTJXclie31fj8P9fnz4uT7+vYWPly/NR1L6iYsQ1k0zt2ndCw1U3FQYfhdBfFUgos
	IBXFewTmJKDZtgf6bAMgOdI/huMGOaJGO/dgO0dELU0cTu9smZU5d+x9sGrJZ1ux1gz+HIkVC3c
	eAfOP5Yd66tMqoUof6ld0nkYSZy5k393z2VxI9+Kfbl6LyQ8FEwQfi+U0HMrywRSM+ZwIICC5H4
	ZjIpGWx3pOjknyg7APDYNKU0QH0zZRGT/PW76fLbW6WiZpU+Q/zjifkv8AKuHTTYXSB4jGmf2N0
	mKJa8P0nzdSqvyevW4/IHeMTQwnEgdTt/j2Cd7cy8hb5rnYBRjp/LYdyMuOAwuCMnltVAOUHiD/
	XDYtHlB9W3z9OamGbSfChrmko5EysukB2FB5octm2SBG/xd07ljn6PIao5ThndZqCGn14ZaAg2E
	fKQ2iTc9xLm+QUr3evIXihaNEcHy4NB7KsrbiA+8VGxGLIyxfcYyVj+VUfxIs9fOpruba+SkUf8
	c3A==
X-Received: by 2002:a05:6402:24a2:b0:6bc:ab23:6f79 with SMTP id 4fb4d7f45d1cf-6bcc04e3684mr7036827a12.5.1796678515273;
        Mon, 07 Dec 2026 13:21:55 -0800 (PST)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com. [209.85.218.43])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3592700a12.34.2026.12.07.13.21.54
        for <linux-pci@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:21:54 -0800 (PST)
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c554de631e7so281509166b.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 13:21:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFA5FWhaGoXN5MqEOgpXJRESj+HcgUVxf+A6j1jSnAEoX0sywKVCS9dbSlVHnprs+Hl8Nfp/jZMo3Q=@vger.kernel.org
X-Received: by 2002:a17:907:9282:b0:c55:4874:e8f2 with SMTP id
 a640c23a62f3a-c554874eab7mr406991366b.15.1796678514393; Mon, 07 Dec 2026
 13:21:54 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
In-Reply-To: <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 13:21:38 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
X-Gm-Features: Aa3M54rxts77YmihJ1oOBuzdQuMchRGzOTRn1IpkXnB4o_Z0NlFCcEuxCWhI_B0
Message-ID: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, gregkh@linuxfoundation.org, kuba@kernel.org, 
	bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Content-Type: text/plain; charset="UTF-8"

This looks interesting, but does bpf really have to have this
disgusting pattern where you have typeless initializers?

It's not the 80's any more. We use proper types. Why can't bpf structs do it?

Having to cast to 'void *' is a sign o fa design problem. Could
whatever design that forces this be improved on?

            Linus

On Mon, 7 Dec 2026 at 13:00, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> +SEC(".struct_ops.link")
> +struct bpf_nic_ops driver = {
> +       .device         = "none",       /* the loader sets it */
> +       .probe          = (void *)igb_probe,
> +       .remove         = (void *)igb_remove,
> +       .open           = (void *)igb_open,
> +       .close          = (void *)igb_close,
> +       .configure      = (void *)igb_configure,
> +       .service        = (void *)igb_service,
> +       .xmit           = (void *)igb_xmit,
> +       .tx_flush       = (void *)igb_tx_flush,
> +       .poll           = (void *)igb_poll,
> +       .irq_enable     = (void *)igb_irq_enable,
> +};
