Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923550;
	b=bNUBzkNF9tikvTzvFlkbRJalVsI6uUloLSRFDn9hNSTzcQkjJ5Sh+uGcqyUtnG5+FgM1
	 3tjx/+KTYg+InaioGU/DtrBIXeA3jihJIZTtuWTk7cLZ6Un6RVN/BS5mRYwEklsG4wAYc
	 GipJAlh+wbkaLzUMYINYVGWCSAQSdPzaK03YAzIoPY0LzsTEhVjAovTHUmCe8azACY4ah
	 vgpPwGao4BVWntCRXfbYG8c4mLhfokyOltViwhdXj8T48iT4lbK1IRlP/wRVVslY2Bzu7
	 XQavf32sadhR/rDma4VRyqJyU9OklBJ2ALr279/QJNegxdDjhftpOeDwfMTz3jXyimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fD+EBSdsty69DxGyTWYo0MRv03fKXKZfxZoW2u9PpTk=;
	b=5jpQcSkdZC33/xxxqPWled/J6bwvnCd0A/VD1q1lWMnEQ7Z/lzkCk+RW5HbTs8P/Miod
	 q4BWD1Cy/SYqFXKZckdo1u27ucbCu/5fXITwkjc8UfVHNEga6BJIjZ8I8PygY1ExOAmmG
	 bMSEaj0lgcFnfTQ2SpjAlg0UH5pRvlmwEJsXb7oyJN8qUpjmo1bcJFdKQEN7xoF+yXbiP
	 OdTJQTps4x+MYiK4DaEOw7iT0txTQH4CNdx5ZON37DaY917rYxXJu9CuENO0ohxJuPh7t
	 v8hcP+gheVKR1On3kf+AT0tGEiV2M1djzf+9/dwKQ0KkdC39n68y3ikWZR/foQbJDWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=at5YJ8JE;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F29606A325
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 17:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F29606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=at5YJ8JE
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so3106697a91.3
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 09:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796923549; x=1797528349; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fD+EBSdsty69DxGyTWYo0MRv03fKXKZfxZoW2u9PpTk=;
        b=at5YJ8JEJ7XpVQjieqXuGltSL1seNhBojwLB+5SXO9QAg/tk82e96737BUZi55YOkF
         b/QiXOgichSqra63lEKO3eEL19HbU/yNeNQPDjmfFg8c4W6i/SslP/wQN/QneTPJ550H
         +Ez9F5er6TSZN19aEJnfRTqi0SV5mjtIanUY6WLW9jwsckFRpfE+Pn7pdhUiOSpvmzhs
         l4U4cR/WzRP+tu8GTMiyu/jGOPU1SRhZCYC4qj3CaicJ+yVvCXW6qYwlJy1rx+kBo5Xm
         8v6ARPY7l+sncEj8lH0aHFzL6dPHT7MDiAK/F0yU4tn6GA+J0BurgNPLUgb3yGbXb/gQ
         4WGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923549; x=1797528349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fD+EBSdsty69DxGyTWYo0MRv03fKXKZfxZoW2u9PpTk=;
        b=iTFn4rI+pcf5M8Yyin1SRfKrRbG8BymxNmvwNwOf6EFZyBVh3HER4OKIbr48AJ+yAO
         diPjgkJS7seO26obGNJLiGQa6i9NUtPQ5Wl0hvsRlodP+0JG79IvwNNd4byJR75X4QX/
         BjeNG0LYHUGSve5+IMFyoYLn+7WDKwclFspcYvd+V5ULpTrwVScoiNla28V8Z7JDK0Wz
         t5EcVHHf0cGRViVgITaprIL3xoPeWpptFfhgCTCrjdVNWZ4E6CMOW3L8xne+ixlIvdVK
         y6x/eOulbww7u51s5fS0rA6i2jy3/8E17V6wi0pzEuGk8uKu7+eDg4b0p1QOuXz0bDJI
         9AeA==
X-Forwarded-Encrypted: i=1; AL+hErFxm2NgFEt+aoKkRL77F+ZwpQhgTfmLpUZs1BRRYQibDWPWmgH1JTvVvRJPHibAwT2xl3xy9KClRaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uErH/PpVRfKtKq3WYT9GArmWhoYkBkyMJrUxSoclG7fTjzDTxEG
	bsNu29K7KxlYEvMRcJ8WtjYgzI54E0EdL+26lKzXjeCAwcPvBWCSasEKlMoyW3UmKGANFepxGqP
	Gbi6eSeM0YQAQYdL+hTa5inpTdDBWEIUyJg==
X-Received: from pjbsv15.prod.google.com ([2002:a17:90b:538f:b0:3b7:e483:45a7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:d2c7:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b86f55428dmr6871031a91.57.1796923548675;
 Thu, 10 Dec 2026 09:25:48 -0800 (PST)
Date: Thu, 10 Dec 2026 17:25:48 +0000
In-Reply-To: <20261130014512.165795-1-tianyaxiong@kylinos.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130014347.164678-1-tianyaxiong@kylinos.cn> <20261130014512.165795-1-tianyaxiong@kylinos.cn>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210172548.3450239-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 2/4] PCI/ASPM: Update saved LNKCTL for every function
 of the link
From: Priyank Rathod <rathodpriyank@google.com>
To: Yaxiong Tian <tianyaxiong@kylinos.cn>
Cc: bhelgaas@google.com, mani@kernel.org, krishna.chundru@oss.qualcomm.com, 
	ilpo.jarvinen@linux.intel.com, lukas@wunner.de, 
	sathyanarayanan.kuppuswamy@linux.intel.com, david.e.box@linux.intel.com, 
	vidyas@nvidia.com, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 30 Nov 2026 09:45:12 +0800, Yaxiong Tian wrote:
>  	/*
> -	 * Update latest ASPM configuration in saved context
> +	 * Update the saved LNKCTL of every function that was programmed
> +	 * above; otherwise pci_restore_state() from a driver's slot_reset()
> +	 * would put the other functions back to the stale ASPMC value and
> +	 * leave the functions of the link disagreeing.
> +	 */
> +	pci_update_aspm_saved_state(parent);
> +	list_for_each_entry(child, &linkbus->devices, bus_list)
> +		pci_update_aspm_saved_state(child);
> +
> +	/* L1 PM Substates are only implemented in function 0 */
>  	pci_save_aspm_l1ss_state(link->downstream);
> -	pci_update_aspm_saved_state(link->downstream);
>  	pci_save_aspm_l1ss_state(parent);
> -	pci_update_aspm_saved_state(parent);

Refreshing pci_update_aspm_saved_state() across every function in
linkbus->devices matches what commit 733cd811b3ac ("PCI/ASPM:
Disable/restore ASPM on every function for multi-function devices")
and pcie_config_aspm_link() already do in hardware per PCIe r7.0,
sec 7.5.3.7.

One small cleanup here: pci_save_aspm_l1ss_state() starts with

	if (pcie_downstream_port(pdev) || !parent)
		return;

and parent (link->pdev) is always a downstream port, so
pci_save_aspm_l1ss_state(parent) is a no-op (parent's L1SS registers are
saved inside pci_save_aspm_l1ss_state(link->downstream)).  Removing that
call makes the code match the new comment.

Also note a pre-existing locking consideration now extended to sibling
functions: pcie_config_aspm_link() runs under pci_bus_sem and aspm_lock
without device_lock(), whereas drivers and PM paths call
pci_save_state()/pci_restore_state() (and pcie_update_saved_devctl()
touches the same u32 data[0] word) without aspm_lock, so a concurrent
save/restore on a non-0 function can race with the snapshot update here.

Thanks,
Priyank
