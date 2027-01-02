Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883665;
	b=P/7OLKQ3R7kGjvuI+3gBCUggDecBM8dxNyauW321+XrLTAohCaFFZ8Bvrjr5ydWUPtmW
	 np2SjJwa0/0HZ1E8v3wk/tS00LwutnNXG7biimGwcEQaK22TXe7ezKMinKy8WoUg+pAPw
	 jLBxumriZXiFtf0wSNQKzNZNV7eSRzfxIPjp4HU1fpmaMDrBA0yljbLhXSG5j9vRhG8fy
	 gNBKvorGPuUwWJvBgQROVuiaWVrYDTcsF5gUNdNuzoakDtmHGv3IUHTF1/u9vz81rSst9
	 L+OB1ILOwPDzZ27UMzU960cG1cCqdTPr5Sao5kvkTFdNvLGMmvDhnACWdEmEu7FlsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
	b=oLHXFASoukYaeLOH9UxgOw2Upo9a9TQN1xrmuaUNMWc8BTrViadv1tUwYF01MVfBQD1q
	 96brS4PT6aRctvYCmZmlkTJ5fepOy16CoVPqTSxJOAHrpx9Zt6Ohb0miQBi9bLKr+6YI6
	 +oFQK7EFK5zMfLvTBGuCKw+93XWPse3JYmIc/PQjZrx77eOUFy6FhyhdG5/8ypuP3xy1F
	 EDFANnYK6whQlWJyZLCg6PNeAzN/yFCBVLPaNpE2eV4fjQ8tRc6MxwyXoNdSA5ym/0HFO
	 R14B+nes2PKgug9hYJks+sP4UsaY22ezcb4L1C5Not68AJ+Nd/EhOBLRwmHP5DyNXUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuNaFk4G;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15560606A685
	for <linux-pci@vger.kernel.org>; Sat,  2 Jan 2027 09:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15560606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuNaFk4G
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f221208eb4so279910f8f.1
        for <linux-pci@vger.kernel.org>; Sat, 02 Jan 2027 01:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883663; x=1799488463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
        b=MuNaFk4GyZXq3xMIYUcyKrkSv3WjJx84FVxjPXy4C3jqNl1KEdIWSJAYP76k8Pof4+
         bAqSpfV6+EVhdPn8dxE+6pIymh0C7rCirvAkY7z+5qihai52UnLwiOipgwLyAdPxMo1X
         dwaBtfVW7hTncKVOOdsaRdANxs/q43c4csYUljVRVx7/0KGjHK3VShf8nMAO4Aa/WzzF
         B+SFC9vS/EANZKWFWEH+XsauNsFLgCjjZCzL7zL1wAhQFvXkJmGuPCQKapy79LtY8Cem
         alkkEw2Pr+cDTA3dOMxz+y0YNPUVk22xxTSzOmKlduHxy/G/cF2RyADFaWKZRxl/7q5O
         T+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883663; x=1799488463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
        b=aDBOr8GiuJ+aT25CKwqIGOCyQZRdjk0Raie2Ye8c3lu+sRASpHJOc+anfmc9ZlSqzQ
         L81A9rz+HVde4uVGB2CXeE1QrL0iEwSFf7wPOnsCltQXLxelIM+QZcaVohikGPsfmM5X
         hzomfRLG9uPjXyjLtTGELWBYzH1d90mG1JatPOvrQbPxG2GYu3AmUuO2B018CQN61REO
         Xmk5tkunM/hq0x78GvgLN31ngKiQK1XM674ujMiN+RGeFXi70f6vofpe4wfGUx2z/oGB
         oqYtC3hRYYNTvDlw7RNqJlwP1y4D5pXmfsuCZ/0DUPRHv5OaQJgySt/oRqA10EUGCw+R
         eQVg==
X-Forwarded-Encrypted: i=1; AL+hErFUhIA+qkTBhDRUrSBHG+L/+AJMvOW5t3LtW0pAUuidruRHZ5mBRGE48RGYRKPRVpIjVLsc+VkLZO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQuELFIsl4cGUh1yRwp3ak8CmGGFtvIW1rmi6wUYT4+b1or4wD
	4kPSeIiT3fwJ92oOPHW0RdY5oxoQLFlR+Ka1EJqYIGHCgrczWl+Rorsz
X-Gm-Gg: AZFdTZcVQlcd2NPeRP9WplmwKXfXhHd6JC2OppfianYO60s2xjL+UFxga1U4JExWZ5P
	hwXOqGgYxhoVMMaLIkgMGyqJcoCkt+pG3nAM7cBmHGbY9Jh1bLuILBrV3llbQVvIvhzuAPv7rAR
	4NQJgFqmeE8oEkYgZbjDu1Bc4wqLGrkouKHuVlm8qJcNuxe9vKgzqtUqCgNEYKOGqq0D38AqCs3
	vgBRmLQIv7pkmWPIjfTbT8DrUTt+mk1aAsLjAiemTN9z7Cx0PdPEKRAnr0klihHOmuve7V5NB2M
	+xQswCY0ylgE0SF9b94qEg7lp1lU6b1/D5VrEbnH9twasbdw/oQo4bR1wVAgj0uQMmPg7J9KDCX
	JaGkv18q+FZ6m2BM4EUHRMQhFvJlLgf9XE0gmq7RcbPpZJ8tLYSbfXb/xMNyyt6J24HfnuPMx1K
	ojJAKvyQJe+Ud68qJ6gGQlYPP8HUZAJWYmG0m2nljIcOwvnGyv5n0/HBgA0LvYzAiYv6L8lbHBR
	kO5Hy6C6t1tlkPP/figTwxP/wcggJUIG6SNl8k4vY7CsJQmBwpKqSQfQneEZ4VblUhIL2n+sRXz
	VWwwwPTWUcrul0Lju72/AnRN5ReyLV2Zz3hHz+y5DIQMk4QLazIB9IJUN2zVNi6j9q6o0052nXF
	6wV1wMw==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr544626505e9.16.1798883663216;
        Sat, 02 Jan 2027 01:54:23 -0800 (PST)
Received: from SheldonCooper ([185.4.35.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm695225285e9.0.2027.01.02.01.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:54:22 -0800 (PST)
From: Victor Carreras <vicajilau@gmail.com>
To: rafael@kernel.org
Cc: hdegoede@redhat.com,
	bhelgaas@google.com,
	lukas@wunner.de,
	mika.westerberg@linux.intel.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] ACPI: x86: Disable wakeup on MSI MS-1592 and MS-1594 dGPU root port
Date: Sat,  2 Jan 2027 10:52:40 +0100
Message-ID: <20270102095240.11334-1-vicajilau@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261111063221.14478-1-vicajilau@gmail.com>
References: <20261024054711.21587-1-vicajilau@gmail.com> <20261111063221.14478-1-vicajilau@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rafael,

Gentle ping on v3. It addresses the Sashiko feedback on v2 by clearing
adev->wakeup.flags.valid from an early PCI fixup.

I retested it today on my MS-1594 without the SSDT workaround: with the
root port and the dGPU in D3cold, the touchpad keeps working.

It still applies cleanly on v7.4. Is there anything else you would like
me to change?

Thanks,
Victor
