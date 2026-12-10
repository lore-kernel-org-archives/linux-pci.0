Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923552;
	b=WJQ0QQrwWQwWTYTaYpXAdMUL++aSDoj36sd3FT5KxeqKb+ZChZ+4R2z7/kEz2VgkJodE
	 boQsijbKbz2ISjKVWJq16QwEyvgf8OwA6C4EPF8b/+gu3kai3IckOu4gYc//EmfOj0ivH
	 kG9cWxGo5+T3rcUZ7eBACCGlqPrMJCqwi0t2zuyL7DzkE7iNuxOhVTqxmoCOhDUTsBl53
	 dhA0Rgrm2VoL3maPLxrkbHDX2SE07Tpyaf6bupb+TVWYtRCv4bRfLogivtUCFk+mNaj+0
	 6TSqnFi8WIsE5eHeUfU4X14FG9vbIcJ6cjcOqu3zdutNjT7hHyDBusaminp5roGGCzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qGjJT6G1ZnuxLZ2n+d5Hbg4kejSXadIYR4/Gz0GR200=;
	b=JSZTN8uXm+JCSFnRH4gszhFCP9CkV3HVxS+uGpTLaSK9oeLfDZcQXPfP3vg7rf2HnZq5
	 AknYEPlVKAzdoTyDHN5cNq8+dvbvc58rbLk4bt3ANkOYCl0GgGooWFn08j62LOS/bFpry
	 wi7ZH1L+jiFFqZl64XaSa65GI8q/lfRBzgh+XkAep9Lf46pDd3yaYYajr06LPzNsVhD2T
	 GSI6JicKQ1Q+WDteUkz7jeEeGbGy+uSLkiKsTZ91xXmS9yJInimeFO89XmbNmwDtky/hU
	 5hQAS2VEoK1DZaMY8T8BLRknVcthBo7da341kWW1MJrmuaorwCwKE9N57Wnp7yEGmkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hZOXLc4y;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CDC606A325
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 17:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CDC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hZOXLc4y
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so73716a12.2
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 09:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796923551; x=1797528351; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGjJT6G1ZnuxLZ2n+d5Hbg4kejSXadIYR4/Gz0GR200=;
        b=hZOXLc4yqZ+HAyuCRIu3/LGxrzZyzOWUdQtId/EFwz4QoFjOKm1kAZOxUJy38pzTIL
         3YFOzLjbEKO/rzD6CiLshKg4YU8SynWXUaf21tKDihKXbol8PFKmXlp+4ri8nuW2jd/u
         SgRSGfrFQk6XCl0GZMbg0WleH5QOr6xQyQY1qRvNzwSS/SRT/OrjrOVOioU3ePjuiENF
         fumtxf27Pn9tK1swLjBjc3R1B8Dtqc0H4dEjE7x9eWJEazyvO6xo+86vb/lxwbKBOhGD
         wPFT/poD2bN7VMhgWVYgZ5Y2S27EzwYfQNcgV73MntD/H0TnuF5/HXh0qVE6C5v93RlA
         7O9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923551; x=1797528351;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGjJT6G1ZnuxLZ2n+d5Hbg4kejSXadIYR4/Gz0GR200=;
        b=0J0k/wjRINnnqmWlHKOVry7GAhcW0XsjbvF8pAqIE65qNQFk279PZgRkXoDbHjwcf9
         vzUUwurtthcrzTHT7sTpFr44gO/GYSLQVztrLcxCJhS//kptrFBg2E5/fnXpcADBgXUD
         53COLEe2Zja39JMbR+IuFIzJJWKxO07N1NQZX9coUeQwArn30B2BXIyYOhTkyLA5zHfU
         VOmdCamirUVRRYbHDCdvw39y1/rGgopOcsmPoeMQY/i/f1a+2fHFJeCk2aW+PgGzTgC6
         bOqUvofKP2cO1I8QcuoKmSh7amoV+kzy93huzBPqB6YvDNPDdiLGgYUwBkNyiTLzkXF9
         NAfA==
X-Forwarded-Encrypted: i=1; AL+hErEvKlsyYqtJgNmxg19iFCbIedRf3VCzQ/e4qsIPHWHzAJK3c0JwuwPutzUGkOv0YKg09ayFQmdLCHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s0BV4Gz7MKiRFdyNTCieEZWWg/duqrJuIFJFjcmasMalzlBEj
	sY8O0mPZNl9/cpE6g2HaqgvweocLx1CdsFw5q7FZpZXN/SL0QbcJTvvOLSE6W/TKzOAzaZEWoaO
	gYRqrAwL63W63q5CavrgdmcMBO/JA6adCcg==
X-Received: from pgww2.prod.google.com ([2002:a05:6a02:2c82:b0:ce1:85f5:f510])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:9192:b0:3e2:827c:2fe2 with SMTP id adf61e73a8af0-41c56ba9332mr8874090637.1.1796923550977;
 Thu, 10 Dec 2026 09:25:50 -0800 (PST)
Date: Thu, 10 Dec 2026 17:25:50 +0000
In-Reply-To: <20261130014529.166068-1-tianyaxiong@kylinos.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130014347.164678-1-tianyaxiong@kylinos.cn> <20261130014529.166068-1-tianyaxiong@kylinos.cn>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210172550.3450527-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 4/4] PCI/ASPM: Skip links whose downstream bus has no
 function 0
From: Priyank Rathod <rathodpriyank@google.com>
To: Yaxiong Tian <tianyaxiong@kylinos.cn>
Cc: bhelgaas@google.com, mani@kernel.org, krishna.chundru@oss.qualcomm.com, 
	ilpo.jarvinen@linux.intel.com, lukas@wunner.de, 
	sathyanarayanan.kuppuswamy@linux.intel.com, david.e.box@linux.intel.com, 
	vidyas@nvidia.com, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 30 Nov 2026 09:45:29 +0800, Yaxiong Tian wrote:
> @@ -1200,6 +1200,15 @@ static struct pcie_link_state *alloc_pcie_link_state(struct pci_dev *pdev)
>  	INIT_LIST_HEAD(&link->sibling);
>  	link->pdev = pdev;
>  	link->downstream = pci_function_0(pdev->subordinate);
> +	if (!link->downstream) {
> +		/*
> +		 * Function 0 is missing, so there is no downstream device to
> +		 * configure ASPM on and no device that implements the L1 PM
> +		 * Substates capability.  Leave the link alone.
> +		 */
> +		kfree(link);
> +		return NULL;
> +	}

Guard looks useful for hypervisor_isolated_pci_functions() (checking
pci_function_0(pdev->subordinate) before kzalloc_obj(*link) would also
avoid the alloc+free).

A couple of related points:

1) Note there is another unguarded pci_function_0(link->pdev->subordinate)
   in pcie_aspm_check_latency():

     struct pci_dev *dev = pci_function_0(link->pdev->subordinate);
     ...
     pcie_capability_read_dword(dev, PCI_EXP_LNKCAP, &lnkcap_dw);

   In pci_destroy_dev(), dev is removed from bus->devices under
   down_write(&pci_bus_sem) and the lock is released before
   pcie_aspm_exit_link_state(dev) runs.  During that window, link is
   still on link_list while pci_function_0(link->pdev->subordinate)
   returns NULL, so a concurrent pcie_aspm_pm_state_change() or
   pcie_aspm_init_link_state() can dereference NULL in
   pcie_aspm_check_latency().

2) Returning NULL here also skips pcie_clkpm_cap_init() and causes
   pci_disable_link_state() on such an isolated non-zero function to
   return -EINVAL, which may matter if the isolated function sits behind
   a physical passthrough link (e.g., Jailhouse) where firmware left
   ASPM enabled or a driver needs it disabled.

Thanks,
Priyank
