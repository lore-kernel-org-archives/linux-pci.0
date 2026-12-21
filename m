Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877270;
	b=Im/l/HgA+KhEqwHc9i0Z3FB/Y7Ei2zDPyQLaqFdgAYGQXUBG1y1bq5MxGboTdEFxvLFw
	 CODtQoq4MtMn12Zhwq5JRX/VOms01g3MDPUUr62lERWvv7LBjdO5tPGt0YvikrYQgwiw9
	 B9jxy/RuWWeZa/V2fl3fM7KZXXBR3hRdOVhvej6B26nbIZ5jisgWxs96qB7tEPA1FXvNA
	 hhSnsOtKN2Ts6CIti7tdVO3uvsqTDSCfMTpkf1PCpvIrAHsPuNyMRg9ZqyVcyfg9uPLQ4
	 Xpvm6JJkW8rmMP5GbQ/sFEpDmw7z7XMK/LVPwpnzbKvroYH+mXlfrofOvo7SwVv6eMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877270;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NTzFXya0Cn8uhJ8+tEYsb7+r3cy5gH0b+SEXgw7Ql0s=;
	b=sR8ntcA9jAXUABcdkkw2al3StbqDVGylRT4azZ2+EAOIUV8pFwzjvCc9EvkKqUu9JCzP
	 xPvS9Qy0sbbJNljHUgOhfRLOmpalmMYwWdRDcUEskwW5cgcPx1bTCf/nby9xHhU1NbsFv
	 8HRgWIuIv2QatcMRBC/b7ajKMwB7vnidMX8sIPMVfOp96ZDo7WKcFyL4D4GLm4a170wVI
	 JveT4aOvbSC5WZNmRTnfcs3JBUohzsoiVgfoh26Os4sHkP7RRWSLjP0yfgPOAsU63+BVh
	 Jck+n0RpIEf871N5ZmUIH1U1kRxPHQKVmqjf4qAKvLKyyasPcKlnxy7VIw1gsY08eWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D270C606A61D
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D270C606A61D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso440245e9.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:21:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877268; x=1798482068;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NTzFXya0Cn8uhJ8+tEYsb7+r3cy5gH0b+SEXgw7Ql0s=;
        b=qxUW0Bt4Or1JJDZg8VaQIDUSZ2atKV5LbLZtbylVqfnFqzboL0IA80ZrbnjXCdANGe
         3Yf3eBVL+qpGTChcp0Vx+5+j9w5N70akzXafJYvqAK9doIq8P6vivt9g2ZHcRTh8zRDX
         SCLARdxE6FmLyBltfN6zj0QX+XNUM3g9mXbJPtoxF7EfhZeJq3XT4O7+ZGSHy/YS4cI4
         hZckTZpEFDNemuhfv0uU18yLoWCnfO6w1d6sx7a3Z41w6OYtZ1+pibqRVvcUAH/gEv8B
         jm3ZM3L6Kr2FecO5/9PeKi4KUCYHmBEaexuU1YLRJ3a9OSEHRKb1CrH2MemxtXPgnnDC
         SAlg==
X-Forwarded-Encrypted: i=1; AL+hErGsy/VTV65t18lN+OlmKffGSDsm5/sbLWRICo7pQqK+xITBcpQeSAHXfazoqgWvX0FNMLn4I6Nl/F8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFusVQpXrOa4QqElkoJ3EhALzNTZ9B2Az77qqyMS9xIyWxPwPHC
	PqL4eGo//pv3/rkNQ8aTsffXTzmHoFDxq1IBSORcOlOGEQCGlfkUZ6cO
X-Gm-Gg: AZFdTZdo07dLSnPjQaGQ1+LkdpzDxem549g/u8O9BjndKsrys1aL3V57P4tdPl0Rf6P
	ugoDGN8kfY/CFaA4jQ9t7WtO4djVejdptS0BIpSl8rKjQhHjSr7CeZN0jmPRU+CUAzDbmtTkwgW
	FhmfyS4XEhllC68YETzWcSNd5qiC0Eg6TeRtYZZPfUgnp5FOi+6OKdfcj8XibtxukC63HMmT7G7
	hehuuOGLxV9TfvUpY042nHmmT/xqmXecjOezuhp9E1FcRnzpom9YOPCG0qINmbinupypIVrHCNu
	yAgf8zedrQRUjsknLLjBUDVAnVCsIOdAjuJfKQNGAXSSOHJwyX+h+xRoTOHoRf92kSDE4IFgjNG
	yZ0Jize0MFtHMvo0bclyRtwNAnABsclpY0E/ZO7OCF6sz++hkE1D3dqlpzkOLCdciqeng9PZBFi
	EzBYcIss5zhbaQr27/Yq5dzqTUG8Meq4sD5O5vPj0G3fTgU0m0iiPBTxBcipO+UiHZjzTpgJ6B1
	iDuybbnJTyX3nBFP3ZOSpOqTkHG6rCAuWCEVXGAr2fDO4IN4Q2qLluxMX+oXvIU+dTgHYdYENCD
	Tr0XLHqQ8w3bl03GEjNLYZQdkB5XiybD/TBVZ3Jy8b36KctdyrECChqXTmoCgFDLV+IqVFDOTu1
	6nSZUYETWFAY26/QxoyXXBYRkHFyRxMTUkQOFOS6pDIOVuw==
X-Received: by 2002:a05:600c:314a:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bdb258b276mr150919075e9.25.1797877268107;
        Mon, 21 Dec 2026 10:21:08 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm211400695e9.10.2026.12.21.10.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:21:07 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: meson: Add system suspend/resume support
Date: Mon, 21 Dec 2026 18:21:05 +0000
Message-ID: <20261221182105.634263-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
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

On 19/12/26 01:17, Igor Velkov wrote:
> Lucas, patch 2 changed, so I have not carried your Tested-by.  Could you
> run v3 on the T7?

v3 works on the Khadas VIM4 (T7) with a Samsung NVMe in the M.2 slot. The
kernel was next-20261215 with pci-meson.c from next-20261218, your v3, and
my unmerged T7 support on top.

With pm_test=platform, 4 deep suspends and 1 s2idle all passed, one of
them during a 1.5 GiB read. genpd switched the T7 PCIE domain off each
time. After each resume the link was at Gen2 x1, the first 64 MiB of the
disk had the same SHA-1, and there were no AER errors. I did not test a
real firmware suspend or hibernation.

One T7 difference touches patch 1: on T7 the APB reset puts the PHY
register back to its default value. So my T7 patch will run
meson_pcie_reset() before the PHY power-on, for T7 only.

About the L2 timeout, you asked if the T7 glue or the NVMe is different.
Bit 12 does work on the T7, but when the link starts in L1 the bit is
cleared too early. I held it for different times before clearing it, with
the link in L1 (0x14) at the start:

  hold time       reached L2 (0x15)
  none, as in v3  0 of 5
  10 us           0 of 1
  100 us          0 of 1
  300 us          0 of 1
  500 us          0 of 1
  1 ms            2 of 5
  2 ms            4 of 4
  5 ms            3 of 3

In the runs that failed, the link was still in recovery (0xd or 0xf) when
the bit was cleared, and then it went back to L1. In one run the link
started in L0, and there the short pulse was enough. Reading the vendor ID
of the NVMe just before the short pulse did not help (1 try).

Could v4 keep the bit set until the LTSSM reads L2 idle, with a timeout?
These numbers are from one board and one drive, so I would not use a fixed
2 ms. I can test v4 here.

Tested-by: Lucas Tanure <tanure@linux.com> # T7, Khadas VIM4

Thanks,
Lucas
