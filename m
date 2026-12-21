Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846086;
	b=282Qm0QgceaXlKVLR15HzIe1/I36Kvn+QraJiP8/48SAA72VWypN5uw2ZswDi1sEt6UP
	 WzvASmhoPBRJMDsSS8U0Mv8oTyKksFrXv6lSC07jFh65HiQhPfKmEVPVO4dAgqmOB+fq+
	 yqS4erjTWhGUozAdyPNpY6+6mKXk+taKcabNRvHNgcX8GEoBIkiJI0w0khhYMSOq31Dq9
	 /hxgBh+CHUtaYMPda4jezDBQIpiasOg5Fa9EJp0tKL2itlgaeLXQXyJahSkQWUw2HVnu5
	 Gs/uoRQ14BsR5BGrbdr3m0JtfAAgQESMdCbzSF+IzEK2lg2Nu4BtuXy8DLcGP1lBuBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=v7oMAoSr9zZjiqpcnY56+9M2V/xAHdOb7pbl6Aj0l6M=;
	b=W/3N7UE9RCgF/nNLWZHKPf+BUrO2Zm+IDvdwfTF+zNRqUifL+J/+WpUyERQ2IuSG5t6W
	 DHyYalEKS9OC3a8JaXxneBHCyyaYvLbz+YXmwRS4bbY+x7+4GRKgmJlIwBcy16jqEsL17
	 iOnpszMyV9HM8ESUIqwDZ8smbnE8oSnEEoHE+t6nrsMidsNdtfkhSyKNabmyz7P2kFKtH
	 205M04bEonzWIDqW6ECFdW8PRqiStwCZngU+iNIIQ0U4PRZ4W9nBETZEfyAIu46XgKf8K
	 lH01MgdNOha5m4qu0rjtSoGKxw39srN2WnPTOUeozdnkjEFgcKCCEfHSvsC2oNHLLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgQyh6yF;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5A2606A335
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 09:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5A2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgQyh6yF
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b961so4284666c88.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 01:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846085; x=1798450885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v7oMAoSr9zZjiqpcnY56+9M2V/xAHdOb7pbl6Aj0l6M=;
        b=LgQyh6yF5Bl7IncC40tgVkVXJmYeBiDFp/MwtWhCtNY367442C57TnQTouOOB+ZmpE
         VVK5qkmZREmddBo95hGucJ8kRuP9JJ6MoiO9kvmqKwSfRMPFROeIqYu+HqWGbmV56WaL
         9OCxv6zrP2Tb27Em4n2G+tfycxgeRNGcl/KUMazWBOSO1LSc4TG3T0tqVpePu67DY7mD
         CuTbnG/j2YmUfpBZZFXxt//J2cN7L9uo+wMRcy2avX4wknL08cEyTboDVHvwiQmbHx2h
         i/DUMNOsrfINylrSIt1iaH56LRmTY7Ubvsj/kwnLwLEfqOpUwNSVW8+fHdyfJMaZ8u/1
         66Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846085; x=1798450885;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7oMAoSr9zZjiqpcnY56+9M2V/xAHdOb7pbl6Aj0l6M=;
        b=1D806BYZ4T4gbbvT/Z0oWYUj66hiVU9EkKcoc2t50RwgQ/G84QRMBqNXdUCX1YBlad
         Roq/PbbdL3poiRlE4MVC650P3i5t+p26Bk3wq85JGdYCHLcT8QVtxZbOkaR5X4aPyq3f
         CxnjSQrspga6dpDUISRJb+JL4BVe7qLCh1jtZX7NIj65vAukNF/tr8bmK3bwYHwJyj2Y
         sI/9QRRrxZkhyikpH8CRIjoBxlGJaONC9fUODyFK/qlKL+GqHPWOsKiY/Tb3pIGvj7EX
         vWTKmnxh4PqMibaXhjqy21rCywCEfDI7MCOkEHmEReQGb+Q+GzOXToRMaPSDl3OSG5Gs
         wgIA==
X-Forwarded-Encrypted: i=1; AL+hErFUtQhsw6PjBQQ4NufABFCiy5ljUbjvujR3V+TxvjjvKA9kmlWPA2NQu8u+7ZqnDZ0Gm5kjop+KC3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcBdEoRI1d4YarQiULvzOaeHH957jbzaJi6U9TiYiACS+WT8sj
	kwOGOHLhzl5pyD+em39TEl3nE9MGghpa8qxeguuglkc7PiOvDjQ+ulGP
X-Gm-Gg: AZFdTZf2oousUfx+06UFWtQhT5vXHPGDrOfrs5E+NjvgfYtVtgtYQ/EeIQv5UgkQJqD
	mH3xLC4Ecsv/0nNWORRnlycC5v0Hbi70CTDbxlrH65mc7DD0QAXSZMciuwpZJWrTREQqrptd35h
	NTuieOMBEtDEDCzH2Sv/DR+HGpEr4IrlpSUAjBdv0DcQG1ICBW++zsloGNwO1qDARVFqgr9FOeo
	6gpt2iG1adJlS5zAFClDaxcAMhjn47w7ABl8/EheC0Pw0yYO2BLp0P4EfOK+6Mtm9PdFpbPRAOm
	PvJm99sXsSGe5t+tQMWgcI2dGrTHo50R/tfoAreY1vktOZ4+LsbbuOjD9wtKzsCIomOWXC3HecU
	OHAiSsfbL3yCuZorJabUs98PPRdUMqYtrra8wosfqD0uRgCrYPEl81wr3Txb0/QtgZzmGMUFoMe
	XWye2sws7U4S0c06cCG+YMfSUb8T0fQfH1/kGa1SQfXOpG3EJeGH+Q7JFvsfchuGUPRlDaOrROH
	VJlvBZiE7suTDBWpYauQ1xNOTq5+0vqydzuD/gtN8NDEwq6DMIcYweKUtkTZM9A0z5Q2mubZ9mG
	JI3rUzhWIi9IncsNJcqtuOqIFtXx/jfGwb5/7+KkV1Oe42bQJ4o70d0v/KNqax77Eu2oYi0JIdx
	0
X-Received: by 2002:a05:701a:cc85:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c63104bcd1mr1791365c88.27.1797846084936;
        Mon, 21 Dec 2026 01:41:24 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm25486154c88.8.2026.12.21.01.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:41:24 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 2/2] PCI: mediatek-gen3: Clarify DT max-link-speed handling
Date: Mon, 21 Dec 2026 01:41:18 -0800
Message-ID: <20261221094118.1843133-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218182801.2254782-1-rathodpriyank@google.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-3-yyh94306@gmail.com> <20261218182801.2254782-1-rathodpriyank@google.com>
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

> - If a DT sets max-link-speed to an invalid value or higher than
>   `max_speed` (excluding -EINVAL when absent), it's currently ignored
>   silently — a dev_warn() there would help catch broken DTs.

Will gate on of_property_present() and warn separately on
invalid/overspeed DT values and on mtk_pcie_get_controller_max_link_speed()
failure.

> - When `dt_speed == max_speed`, setting `pcie->max_link_speed = dt_speed`
>   reprograms PCIE_SETTING_REG and LNKCTL2 even though hardware defaults
>   already match; leaving `pcie->max_link_speed` at 0 when `dt_speed >=
>   max_speed` matches the "0 for hardware defaults" doc comment from
>   patch 1/2.

Keeping `dt_speed <= max_speed`: PCIE_BASE_CFG_SPEED only reports
capability, and with optional mac_reset, EN7581's SKIP_PCIE_RSTB path,
and sticky TLS across resume (PCIe r6.0 sec 7.5.3.19), register contents
aren't guaranteed to match max_speed. Will update the @max_link_speed doc
to "or 0 to leave controller speed settings unchanged" and only log
dev_info() when `dt_speed < max_speed`.
