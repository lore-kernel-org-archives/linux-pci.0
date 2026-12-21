Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846079;
	b=fF+9+oFJx0sP3RbyHnWUjrm+igRV8PxlS5SbfI+hR0YOcqqVnr9dWQtm2TPUTx+9ccXX
	 MXZxCreYyBFdMTgta6+ATa/TCD5QT6/fWL6o2PU/A0MvlHS+hnDpkvGNpqWyV1MPAuOkk
	 VD2BxeIBIr9dJ2TMyPysQa2SpAHdAV90r0DXIpM086YjMydVDNMVGupqMoExjQWWN/EYt
	 h4FluusPe8oM6BOCWPg2nL+lFkbvFT+H9Dre5I1eKrTy0TjyKt40K3zp+Ys3buRocdVgC
	 XyRebw8uK9TZKp3JbEIgdA3s/yvqq5UGdaKpsfhkQUykDZEBqnhC3aHh6hgGGNzP0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CqygBk87JoFaE7xaqa29O5ZqmNx7M+jl41q8kWzeGFk=;
	b=oelfGxfKLHyveIA1vtlRo5s4ZstghfY2+kqLxPPdbjyNaBdGh2ZPVzND2YEwP3pBD7ZB
	 RbkE6P0rDxrIr5NBnbtiYzThw70nANXIHyn8fPxEwoA/8ogKkYswIiZ60N1TYWL856iaV
	 Lp5oaC0VFsv7JRELF5yB1iI8d9uX911dm+l9QKsqATm+TqPK8z+8vk8kK5VR5KAUIT6zA
	 VoJ4LbQyXROBfi0Qc4xMMhlHEszKAZK8WdApilTRja435pR9fM7UG6P5Vg9ZjNw9q+1T1
	 JsqL/D/b8fYBMynI8bFHJ4m3ca7gOJz2xaSxg6BbZf5AIDu83V15JTwDGhEn8zSqfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u4YH/c5y";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0C9606A337
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 09:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0C9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4YH/c5y
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso9032779c88.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 01:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846078; x=1798450878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqygBk87JoFaE7xaqa29O5ZqmNx7M+jl41q8kWzeGFk=;
        b=u4YH/c5yGY/g6CIfXBKqun1MeBYReRTkvHZr01MR9bX/ZQ/F3YS/1YNBLZLSeiev+2
         Ocucrl5/6u9edstTvRP4V8T7HI59f81uXW89sIo90/i3tIdpmqe9BldfvUhg2IcjKAjf
         BfnZ+lgL7a1nTNieNhEorIPKwk53jXzRJ2hdocPRHpkGYYZRnTRbyMp7Y5eCYeMkachK
         sOc+aYO7wQfho0eNgIPFjRiTFYn/nOpfo3mp5tNRi1XkRJ5G+g3+YAmzXFALE76vQTDj
         TBdFtdJBvOeXN7xkmiblABWvmWr8dEGO0lZniuBLj0DJbGFaR0+w/gAZtYgzl1C1ySZs
         2QWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846078; x=1798450878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CqygBk87JoFaE7xaqa29O5ZqmNx7M+jl41q8kWzeGFk=;
        b=pJoIU/YDYyrR2m/yBLBnaZ4fSYxymIAPw1ZX8NoHy2iKrtNSd7hvoMX3lrnPaww4ES
         2FGd6Jqr4kP0Xf8r7Fkx5jlxfQBIbqaJarSf1Qtok2HGwDNBK6dE3QrbCnP+UxTuOu2I
         ZtVMNyThbbkCEJccl6tJPfBEYfCUwPbftBc76DFtWwlY6lWjhIXaR4copWh7UXCL9SSm
         +9i1q+DTW19xiL9MwFP8ekMkdPP/bpXUeCR+StcyirGwFS7CxgpJhbjNzNfWjLGsZFG0
         Dn8HVNLZAW9k3kRcpJDv/3B9DpYe63KfDD8MMT9qbIj9TXW+ES1rGYaOPpZsWt9ToPIj
         nYDw==
X-Forwarded-Encrypted: i=1; AL+hErEkUm6I66GWGAIrhSCiqgIdkECcjpnsfhavfQOpJJmUnKBOpZA4I7DZygbLQn7xp46AIC7q2VAw4JA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHTDLkkU/AA9Z8gL2K2ZOIJY0DQ2qMVOwH2cVJzaWWL3aPgtE3
	FrDEcAKl0XFtquNSAoe/hstuC+f60c0hRgd/unv7OGznimdjlbaiGV+p
X-Gm-Gg: AZFdTZd0wUX6OjMGL58yK4FE3f1aaBCibDQNwcmMX8nWaP/f9dGlHbyQnQPfxCSxH+k
	tI4JQvqTQ5w1YMfRh7xy00YO2EN5WIkRHHX8xm9xjlmw+LdKXumXNCR1Fq3j6Ag8HW95UG20M4m
	cukqOgOjLLACPDBvBJkdfDqmO27me1w0REe3hOq0/T9vb57aC0wjFjZR+bmKznEzBp7d31MxCA7
	JYOHw4DNTDvsmMqySApxvhmZW8kHoTJCLheaq9oiofLW6ithRuUeUIuEWgDJJgxUmlDc/RPmLDM
	kEEbrPG7fhjTmMA7psM6e+JJpv8YHBK+eTh9OEqr5AVly/p3PJSkF89Fb1mvL8LwPRvEQvdSGjc
	EYOxioNQtFB4flL+IEnLGMnsrwUlUK2R5eN57kW82CfUtEfdaSlmZJz1VVqFZ7R2rc0Echd3j5C
	V4VNaIYu6sBx88NjBQAn/nwxSBZyqrLLDBzCh5zZYsLoMjUqrGTRrmpDNQUo8+o09qduR+XDg55
	c2e8GK2tnDi1TCLj5F66N+48I+YVKJFmGdqrflKF5Iloai5F5OYd18rYT9uOhMdCzsuLoQP5WuE
	jsH3ChnXeN4JF+8H1O3LHnK7f61vZouRjzoZWoGXJFJng2MHnJ8QO8Y=
X-Received: by 2002:a05:7301:2f9b:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38a9a04596dmr9361537eec.15.1797846077621;
        Mon, 21 Dec 2026 01:41:17 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm22809319eec.28.2026.12.21.01.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:41:17 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 1/2] PCI: mediatek-gen3: Use controller max link speed for link training delay
Date: Mon, 21 Dec 2026 01:41:10 -0800
Message-ID: <20261221094110.1842877-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218182759.2254562-1-rathodpriyank@google.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-2-yyh94306@gmail.com> <20261218182759.2254562-1-rathodpriyank@google.com>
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

> - mtk_pcie_get_controller_max_link_speed() returns -EINVAL if
>   PCIE_BASE_CFG_SPEED reads 0. Passing that straight into
>   pci_host_common_link_train_delay() will evaluate -EINVAL > 2 as
>   false and silently skip the delay. Handling < 0 explicitly (or
>   failing/warning) would make that clear.
>
> - On <= 5.0 GT/s controllers without SKIP_PCIE_RSTB,
>   mtk_pcie_devices_power_up() runs msleep(PCIE_T_PVPERL_MS) *before*
>   deasserting PCIE_PE_RSTB, and pci_host_common_link_train_delay(<= 2)
>   sleeps 0 ms. If the link comes up quickly in readl_poll_timeout(),
>   enumeration can start less than 100 ms after PERST# deassertion
>   (PCIe r6.0 sec 6.6.1).

Handling both `< 0` and `<= 2` without `SKIP_PCIE_RSTB` leaves almost
every path sleeping 100 ms after link-up anyway (except a SKIP_PCIE_RSTB
port capped to <= 5.0 GT/s).

How about replacing pci_host_common_link_train_delay() with an
unconditional msleep(PCIE_RESET_CONFIG_WAIT_MS) after
readl_poll_timeout()? That covers both PCIe r6.0 sec 6.6.1 clauses and
unknown capability directly.
