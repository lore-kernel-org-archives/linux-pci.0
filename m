Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626960;
	b=cqAu0wtTZjh7LkqpxYinxLT7UN+A7p8NRb6/6rVX2HDb2mr6vPYlN+zLMj/ytJKniG8+
	 4Tm/Dry24llK5AjJFc5PKqATsNNHM+DHDGjjwQNMXtKJdRKO98Bf3WKbsKIPb2w2fDUG3
	 E5Mj+6GYON4wHFazsQW0GAFe3IWrP6X7rfKzDMcUv8nOZu4TY1ZuUxMpdgLGxK6M0U7Qh
	 /DtiIIXQBCJgwaiVhtPDUtXPV1lxFYQzCC1lHh/5CqUyJ6uI9c/JCIxIXxdx7+Jy+czRJ
	 JRKrz4AI2mE7aPSQNvlWIvX8wY4YEKTS7zuF5Uc7Uhv/nfw9/bFRmBwqbzsowOI5TkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BMnscNRGcZuKm/kHfZsPmESmOiHiEZA9PUP+DOVls0c=;
	b=QkSWPmcMCQD5YvuUVfQCgoCq7agqu8R/yv8uTDPa7DY7qo/b6pflUhUbe8QcvV2wOhlh
	 oMMOlonAKVPx/LVG1rTh4PJeND1QUVnLU9BPHj919cKlHTe6NmpOaOfE3cvg3bmgtUSYH
	 zgJruhe/TeGhjLkdQYfTK8E36K2cIGaCWKSkZShYXVtXqCTSrqANwklZoomrbH7Q2ptdP
	 SsgsylxwyPnjwgSSjfprLhLs5jmgZawX73JqZTfJ0joDw+Dd7iluRSFFuGVUMT5/KR4A8
	 KJ/hbFWJDhByhaloOSgtsH4i44TMzqwtiFtcdmGZDyLBPUhf+KjbwttkrQLEv8E2Svw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1l3+W17;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D36606A339
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 20:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D36606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1l3+W17
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so2506896a91.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 12:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626959; x=1798231759; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BMnscNRGcZuKm/kHfZsPmESmOiHiEZA9PUP+DOVls0c=;
        b=c1l3+W171nVcxssyhgqDc9gDZVBxFCzciUR3Hl9xVRrjeT5AG4Nt57c9omWpjW7/6H
         Bl+MrYvryUIKzXRTz7xcNGnxJpF9pMnVO6hAyJF9jUDQmWwZuPvVFiFejKh2m9w1q38G
         QLUkjaWMT3CVjje82NB+sVXu9fEQOgvYyo3UUv2uhDdFO7OokOz9Gj5lgx13MC10NiMb
         8bAoYkE2DtUazrgCKs6N53BG03C4D4N6CBwolxAcL5tQZqkPi30AVVmEHgEbkmbdnRad
         ifco6iq1TFrQTFY99rqtx652fE0YrgqkPP37rEPYTKRRB9gkCAbpuWcVyndv6ttepJEq
         anVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626959; x=1798231759;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMnscNRGcZuKm/kHfZsPmESmOiHiEZA9PUP+DOVls0c=;
        b=cac0ikUXmNVjTKin6BHW4CSxbK3Oy/ZzaR0jcFFYIz1KZkjCsG+q/qFx4GGwXRaNJc
         9juF4jj0H3RgPVrCFDeU63tSq0ntzjBJONN/2J0nOx3odhDrLnNtotL586btez/jBoD0
         7F2lCqGshOofO28fMWyODgIrCLeZQ04AmgSlDmdkA4L7ADKTSCdjpPbQIaqSgDix96CA
         XdFSi7UDVSz5O/sWYhuRiKuTD6+rWGimPCdfs1IjHSYgXtJ8+cYTW4es7lvSaaqmjd/m
         LNw+LY7oDhuKlkDzyOq5wTfvSd9VzgPqGq9o7ZlRECb1HkdLtpxGarlmfmgKr4LYepdZ
         ZhuA==
X-Gm-Message-State: AB4q+uGJNUexES06juuaQYlnedtZg0w98g5TzEKeiwcRaSb9C7DrXLCj
	ksT6IXafcfnJdlQbxAOfXJb7KBN7+tDVMcufVuxZaYYtTqfY6krORyD62JGACUqGoFRbM0c79Ci
	5WYaFplG7n65t13ayz14e7pOKh98SLRUyJg==
X-Received: from pjhu60.prod.google.com ([2002:a17:90a:51c2:b0:3b8:cf9:88fd])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2dcd:b0:3b9:5cca:745b with SMTP id 98e67ed59e1d1-3b98f6bf3dfmr2940141a91.53.1797626958839;
 Fri, 18 Dec 2026 12:49:18 -0800 (PST)
Date: Fri, 18 Dec 2026 20:49:18 +0000
In-Reply-To: <sashiko-outbox-278180@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218161849.1123932-1-rathodpriyank@google.com> <sashiko-outbox-278180@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218204918.2829742-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/ERR: Don't report recovery of devices disconnected
 before resume
From: Priyank Rathod <rathodpriyank@google.com>
To: sashiko-bot@kernel.org
Cc: linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Good catches, thanks. I just sent v2 tracking devices that entered
recovery in a per-invocation sorted array so later callbacks skip
pre-disconnected siblings and hot-added devices, adding PCI_DEV_STOPPED
in pci_stop_dev() to close the safe-removal window before
pci_destroy_dev(), and preserving PCI_ERR_UNC_SURPDN when clearing fatal
AER status if native DPC is concurrently triggered on a hot-plug port:

https://lore.kernel.org/linux-pci/20261218204845.2828767-1-rathodpriyank@google.com/
