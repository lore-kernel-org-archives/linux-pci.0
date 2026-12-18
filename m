Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616579;
	b=yMd4e+41mzJMnBua/rbGsz44EmGtJ6tmwYL1BJpg84essPes673YnzsYXHi3dC/NwEDn
	 lNEw/INfbuDWIA3qcFZK2SYjITS8wiRLgBjiVd3cF7z6wKchij6jrPa+OiEWY5LG8AMmo
	 ObtCJHl5VYuXhGdoj0c5EyxJPVmjLjKXPv7oHbHoYTtUgrSxcKi9fWPdOMWV+wm8L+Cfy
	 mDbX/6YqAEgveT/frhmpg+MrUQI13LO+S7WypWn/ylH7zGgnRDh4Ohuff7Nxn0wQx3pTw
	 hJPmwzC84VQZylj8uB2fnOcIR2lyynWsn75v8r6aP89KiBMpWs7wynnPRFDnnnVPlCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qyK8FHHY/tDcFVFsyLek0urxw5EbOsdiU/sHOXj9kgY=;
	b=jLa0EBZW4l+lhhyLAIcdClPCJIpkNlBrZ2bizLmIgb3tq+CqNI154td3Fuvm4S2ZUjhs
	 X2g4aYLKrYrvuo0ZpqI9da16YsLC8wBAOnJSnc1sG5fsSjmP6/lGbKKWnE/te7ZDOR3V4
	 ZIFzWHCq3SmBOcrW46uNG9MDyc16DwXJdwpI5e/AslbQ2zaD3PwyVVT0tSQnyoGPVPaLx
	 NLr7RTmITOm7Fj08z926ebkwKN0BINO4WoxgrHuIvlZDU/aaYr0WQxbyvgDRXs5icRkLA
	 j/2HAvgxd6Zlwy2bbhslw6HGAeQVpyNBG3l2bL/hmCAfDCTwutdDE8IaWmHqJU/8TWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fnL1zv10;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D1E606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D1E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fnL1zv10
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso2790711a91.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616579; x=1798221379; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qyK8FHHY/tDcFVFsyLek0urxw5EbOsdiU/sHOXj9kgY=;
        b=fnL1zv10duwYNtYHRBzSdCeV1WVATCuD0m66NgOAk2qiZRpeTM1nn7J81DazF8GVgF
         jlwm7DE0Tx9+NPkupV5uE4DbxE2AC86aTwk0Z5pKKrHPClU+/FF1BPQnOaqONq33tE+O
         wc2bMXa3FvSkIb1i6di8NNKfLXYef0mNMLsLd8K4aB1HOkMhKqY8pdFCEb4sT08/jWQw
         vawLC9s9sdwigWDiIs9V0/7pARydQHD7UlS3eS6JSVCDvqOcutDKntyUtCQJVMfR74/K
         u8mcIZNvc5cYlyJk1w258X0gcVbv77+Uh5dS67/HCO4ntvG9x7iEh1oR4G7YMYNjV+ea
         HSGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616579; x=1798221379;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyK8FHHY/tDcFVFsyLek0urxw5EbOsdiU/sHOXj9kgY=;
        b=do8bYpK8kwHCaf7AMUcxwc4Nstbxx9vi9qGZnVE55fWK+I2p2FY6X+UDwRHK8nGeL1
         byh9Qckv0v1YqhicPWKxCTwU6UlDqP+S01jrRpwv3TRsCWpEwk2/RNBbx3e8AIVk++lR
         9fFI4Cp8qoRnz6k6RVtBQzcSer+HoTQIMv9y0X44lb40ldHdexkVC5/ZTB4XBDSXaBtE
         Sl77nUe3aiEQEwS08NWRmOHX8vBmJL9f4elwOSPoQdus+F+R8JKG8byDyvdbKjs2bRDs
         04ovz2mfOpUYx0FlRhDwichcJUgAeUDWF02EezhgRGB0qz4oIf9mH8nBDH6GTK4J0RKb
         BhRQ==
X-Forwarded-Encrypted: i=1; AL+hErHmsy7qx92DirtKNj39+pJOW6EuSGUtOa0skY/NKeVmBYEvo2vEfnvq7bD19ERvv3bYZdK3eFF0gx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+HU9iMvalqTiuCm5YRZU5y+2O7bgnEsHskevoyViNPtkN8vnF
	T0smyhlLbFkLRphhMBA20yG0tdkw5bZhVXA8Kg1YfsvA06bcQ5w4pq1omCYzgnCqRncyV7hkz1l
	f0+r7CdOMXKiieRfhc6k7wzRsbTEWbKW7YA==
X-Received: from pjbgc6.prod.google.com ([2002:a17:90b:3106:b0:3b9:3d5c:857e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2e49:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b96fe685c8mr5499972a91.4.1797616578522;
 Fri, 18 Dec 2026 09:56:18 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:17 +0000
In-Reply-To: <20261218161031.32648-1-18255117159@163.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218161031.32648-1-18255117159@163.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175617.1885927-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI: of_property: Remove dead IORESOURCE_MEM_64 check
From: Priyank Rathod <rathodpriyank@google.com>
To: Hans Zhang <18255117159@163.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Hans,

On Sat, 19 Dec 2026 00:10:31 +0800, Hans Zhang wrote:
> resource_type() returns res->flags & IORESOURCE_TYPE_BITS (0x1f00),
> which cannot contain IORESOURCE_MEM_64 (0x00100000), so
> resource_type(res) & IORESOURCE_MEM_64 is always false.

Looks good to me =E2=80=94 clean dead-code removal with no behavior change
since resource_type() masks to IORESOURCE_TYPE_BITS.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
