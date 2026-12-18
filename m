Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618482;
	b=Uc1RUdkttDBAW+ekT6H27HaYOjF504EfG4FohJtkm5BQCSD3PWddcoNYVDNOPeoJtl+g
	 jln14X+4NRJ/+ghV0bLJCm+RoGVYmxhfvDmxzyffiwov2EQmnqXXLHRF18EsgiFdZ3Dnr
	 CbAOS1rSSJXt1dNJDlmaY0Z7EC6gfMg2ByGlXfjVfMRSB4s8NtZIc9RslFQyl+0B/PVHP
	 ODQKPfgBqyNT0HJ+3VpuRO1yqsFeQLMeiaJGMUlcPyx0uO98hGkYipNkb8LvnzOnJ8sR2
	 9SDxypgYbk9cR101+fFao6jAKPFhH89X1JiU5xNs02tN/QX+iBgtruIJVsKZGefD1WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=;
	b=hPkMEM9ZOJ+ZVh5HOqdbVjmeH2BGFOV3+L65ILOJyH87p5bU8djdBnNrVVeMB+K4Ney5
	 nF8C3A5jfOluo9x1fn8D86kaonEAWobNYV6G52ophM1UaYRDuWcp3MX7y1eNVX9JiJrKF
	 rEdOKKzkz0xqo1eZ3f1l4WGXVuy5joBweQuNnMql3r4Qo+pC+Xts/L550Sg1Zj+wHu96O
	 xMXWZVrmZhjR8Kudcs0aPYlJ7aLwLnVH5Kwp8HSDLL8CNU1DFLxzRLdx0uMepp7ZYYtsm
	 FECZgpxPg07NVEtXJLBywWwxPP7Nag5CbqAIRLoVUg+WuRx+IzR0lspK+P2n3ni0rOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJDvLBLW;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5207F606A685
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5207F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJDvLBLW
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-866122ebdacso2770786a34.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 10:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618481; x=1798223281; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=;
        b=PJDvLBLWxOyZkHHqqR2Dyq5H7ZSJtg0W0WjLVSgU9sgYe5VxhzOjY5UC3lk7P8vuKT
         ju3yXoKrHnM1N4+YaAfwEclG/RekaOZ/1HIoPOuuBGxjelkI7ZloD24MkxhJa90He0MF
         djnxY5rsAmMU2vXBDfJ8paqtgFasK2E3iTpVOeBbD6A7ND7HvItTr9Oiofio51/BdSVV
         ZOzfcjXCEo3f4e9kja5J7B4Vur1XMPmC2jCFcB1fJxY1w5i3VGad/y9ZF/5XfqV+yV0k
         q01kU3qD4A9oSxJkfnQWTU42RhEk0FI2I70Cz03ZHgl7MkWI2e+x53CVCRG1RZOhstN5
         w25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618481; x=1798223281;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=;
        b=XjwPTcEMhjmNnRyTYGEQjw5kjA+Wkh40seI5mYXYCYWUjB9Kwtdyd4EIr2zfEqbLF7
         X/4HC6+9cX4q4WfhPXmAQvyPcszm7ad4M1M1dA4Oszeuz/cvYtyMbG+fNuae2rNZQMyW
         LgoRBC3LoNAs6SMbGUYLQkOZpJMYpsMqmS4Qa6B2fvcqbs6ss6KpjCeAsWVqA1Ph5dFh
         3u3PGK1Nl9naKS9UxeS1u00ei6z6exPupu44sZ0jHXeZOCcoC3nNwnP7APJfWp5zL64c
         SgJBJ+KOCX2EPyAo6oOtx8LhMwbFmGK6sXlrlwZXv4zww1/8TdKCZHVn57IZljTyAhtJ
         xgDg==
X-Forwarded-Encrypted: i=1; AL+hErE4gW15TMMhHu2zhscvlPWSd43N+C3QEX4cFgwoj7zCBJrGl3T822PulIawVD/BGDLn7//zvjenoWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGELZZgx7zMA+HUPPV2V5uLCX0ZmXBY2YSaKyeIZp/SaetFnD3R
	G7VoB7NMjLgmF/gbqOFD2ImNUiwac5z9DXK69RQ8SBW2wwwT0GeDvAthfh3/Ms6VCX+6NTnVr4M
	rF/ZuM/Ztwnydq9RKdyKj5N65PNhKILBWuQ==
X-Received: from ilec1-n2.prod.google.com ([2002:a05:6e02:6141:20b0:54e:aa51:59c4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fd2:b0:571:846e:6f08 with SMTP id 5614622812f47-5826efaa8demr5335740b6e.5.1797618480921;
 Fri, 18 Dec 2026 10:28:00 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:59 +0000
In-Reply-To: <20261218031834.2719139-2-yyh94306@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182759.2254562-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/2] PCI: mediatek-gen3: Use controller max link speed for
 link training delay
From: Priyank Rathod <rathodpriyank@google.com>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, Hans Zhang <18255117159@163.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Bjorn Helgaas <helgaas@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Yanghan,

A couple of edge cases I spotted in patch 1/2:

- mtk_pcie_get_controller_max_link_speed() returns -EINVAL if
  PCIE_BASE_CFG_SPEED reads 0. Passing that straight into
  pci_host_common_link_train_delay() will evaluate `-EINVAL > 2` as
  false and silently skip the delay. Handling `< 0` explicitly (or
  failing/warning) would make that clear.

- On <= 5.0 GT/s controllers without SKIP_PCIE_RSTB,
  mtk_pcie_devices_power_up() runs msleep(PCIE_T_PVPERL_MS) *before*
  deasserting PCIE_PE_RSTB, and pci_host_common_link_train_delay(<= 2)
  sleeps 0 ms. If the link comes up quickly in readl_poll_timeout(),
  enumeration can start less than 100 ms after PERST# deassertion
  (PCIe r6.0 sec 6.6.1).

Thanks,
Priyank
