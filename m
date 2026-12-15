Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375491;
	b=yADCTG/u3UZmR5xc7yDt0e5ROrFKFdmVOsG3Uf5CECad5ea9pVvxMvoRfb1FXnix4EKk
	 onWP+dusrQcwxSqjkMqFkfxIz62PyAVrWUwiFUozjeoasLmxznGhXM+Y5JakkXqDZiSbo
	 M6nk4tKFmL26TnTMYInIJnmjdgMqf2+BeH+gYCGHiW+qEukNB6HZPJ/wR0eQ0/Lm9Rtyb
	 SzlfsIe0vF4q6jb4VCgObb4WInk5CmV6+fbRbpVljs68yMD9EJa007VS9f1bkFrooGn0z
	 BqKNk+0QdTWy4wdYsbAozt44gD3MwiBuqpT4ImaSpNlLhzlxPG5yE5DRiLSP0NKlbcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375491;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AAdl8bm+hUB69ic0n5r7MA97fz6fotg3gqe635oOCpo=;
	b=hYcwP2FHKFzAuVqHGYCCrpdrUIWoqg2Il3p7RwIVTHs2TkX+dbSM70jdHaT1azi2uwUt
	 /fyCtdyszBxX2S9aJjzmJiK0JpgsKPoaAyCkXzOKmcb6UkYfF/XnEVrmKsTK3ReTsTTWf
	 TVlY3ys/Pq36g3AwFcCIUyDsSMn71qc2mK53vbPStFX/o7SjKgYObJVCfU4/vUhVEL4f7
	 oKEh3xxlqYq6cPwB6wAKH1jv0fw92aMXKh7d4Pxc1DBjHYlZ8Lc1HdLH4D9uBECVir8xR
	 cyU1mvRlzbhYGbc584HD9tWHFpD9tN2jrirCWsyJJBQmnkAoQowP3gfRvPooIhOw4LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C7C606A31F
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 22:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so9526515e9.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 14:58:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375490; x=1797980290;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAdl8bm+hUB69ic0n5r7MA97fz6fotg3gqe635oOCpo=;
        b=rr/GwtMl0eeWR0ikDwbcWYQP1Peh1TfcSZM+toL29L9GBph94j4Kisu/F53gW6m0ds
         W5N+R+QheCLMrhdfsNze0drDXahmv3VdYIl300J0oQhZtfqwZi6vTLvg9kKWIO/8y1jB
         aigIgx0H2QiLh+GM3KzcbPK5Zl1RMvd1HxBTNf9WmXV9qyA6CWDLtLJXqEw3Y+CNIrij
         on1MXEUsn5IJK2zYjCaSlKSXjsa7aV5lQtWD8PdeBFCrJWpSLL6QcLiiBv75vb7vZ6Nj
         mL0WtgNfFyYbgfRL5dzhOWa/5q2I4IPeTz/hjEWl1n457e3k3cQaD99wuWQ9TpdMRzos
         pDUw==
X-Forwarded-Encrypted: i=1; AL+hErFSvsoogqGQ7EsLgjXzoAwsbB51PL/PhYJPL0g8O01S4mLuHqrS2YN/39V9q6GxYd6j2bXjKuQSFXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+c4eeUqJ7UATudj1E6GHg6HHj/lMFL/J3AVozv3PiQ1Z9KBES
	NrieVrKYwVXMhDRw94k4INsmwZwWuk/yUB0+9E8uniogIvaAmpHqne104uJPeA==
X-Gm-Gg: AZFdTZejbKENznpG+bByYaGo+oXJo54Jle7U0FDW71o9IH8b3UpWh2vOVeZedmGkCpV
	x8Ewz2w3ec4bz/ZyJ16uWXJhfs2IbwDDcI5o9PAGu89/TFhEr1VskHeZ4SAY36O5D3H8/L6s8ZQ
	OezJw2gQ+q8r1PFZlAAOr1Ts0o/pX32r9Wdhh56VlTQPN1gwExzyZ7H/XC1wLmKRLjCHvKhe/xc
	gQltVf/N68u23s7Su+CY0wEH+8ck2jEVbbNcwFpzc9b7HcHFAaR2QTzjIncyZEqED6zc5PMTGPX
	L4GCCehoPaQ0IadYW6zngpgnVk/AlLsudRkHXFH8bK6+ZL2zftdPexGBbAQ5w7yux50TCTgj/J2
	ScveLqPweCPJIq9nO693MY3IG5ShlBWfNokI3XvlyOQPEBZLZ+6lD/jgfedXaOxtfJidY55V2pr
	kP0HG74VCCXBzaqNSRvV/rv66X/c9rHGIj4e1caMhjs6OmboR2QL5xOaw9hekX/6MbcBHyBP3UU
	9u/osGUTsk9sHyawLAGXv3VWjTtOWThE8UXa6Lr7Us/iN9OvEdTobbyHigQXXZsjoY8kAMakn5C
	3Pk0ip0rgrQwBHx554cnhlqGDStKa13OZ0KzX72RxJTHtLoqniq2vosqFVkXcJYB2DeNjnJ7mcm
	Q8j3EIyD/3uZWd5tckMCCg3M6
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd936c9588mr7355895e9.29.1797375489682;
        Tue, 15 Dec 2026 14:58:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm273577235e9.4.2026.12.15.14.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:58:08 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Andrew Murray <amurray@thegoodpenguin.co.uk>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Date: Tue, 15 Dec 2026 22:58:03 +0000
Message-ID: <20261215225803.459886-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Igor,

I tested v2 on a Khadas VIM4 (Amlogic T7), on next-20261215 with my
unsent T7 PCIe support on top, and a Samsung NVMe on the M.2 slot.

With pm_test=platform, genpd switches the T7 PCIE domain off (its idle
count goes up by one) and resume works: the link trains again at Gen2 x1,
the NVMe comes back, and the first 64 MiB of the disk read back with the
same SHA-1 as before the suspend. No errors in the log.

One thing: suspend always prints

  meson-pcie f5000000.pcie: Timeout waiting for L2 entry! LTSSM: 0x14

0x14 is L1 idle; ASPM L1 is enabled on this link. So the pulse on bit 12
of PCIE_CFG0 does not take the link to L2 here, and the DWC core goes on
after the timeout. The T7 datasheet I have does not describe the
PCIE_CFG registers, so I cannot say whether bit 12 is the same on the
T7. If you want me to test something for v3, I can.

Tested-by: Lucas Tanure <tanure@linux.com> # T7, Khadas VIM4

Thanks,
Lucas
