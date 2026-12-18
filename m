Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563923;
	b=PaIwXirAlBJk9p3gYDYyVg2qM7jo2KMdQMQ8D4fRS4GbMex+VTk9EOuzk50+JEzj9cnX
	 AAdqTG0f6j6sxFq9T+re4buAq2O+hFgzrw/zNis8+dx32gJGRUjiWKhRCz8iHSeXeJVfM
	 AuzF0vXkySV1RP944MMVZIAGD071f+a4mYYWRfB6Y37fo/77ERyF6I0+01EXuUaVs796c
	 uGuy+JSSraaOry4cx3C+4Riv5SAXXLmeINRiDiHtqzTkk50V+TGNipQJ3a53dCOAtnsaH
	 BPETKT6izGPPV4RC5pC9JrOUGBmFW2yUbsjaSoI1JkG83QDku+XoZYXhloFCLYbKBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zf6edHXZ2p3YubPsCA8l79JGi+vJV3ODL0JbnpwvaQo=;
	b=d1q1YwC+vcVpaGl3ObX1yl+rrpSbheMRmpnQW/Ttg2XFV4gj6snspHxT193wEC39VET9
	 x0CyHxk9GVAAP3Rn2pPMXP8cEF0mDkxiN5lmFC11hXX05+AWXpcKQKqdxeD3mihZ8lMDr
	 /EQSvtXz189tOAgLZWdbj79AYoDTC54iLOVoFRpr8iUQKDMGRz7L2yVqTuV2ytaOZMskB
	 pD37n7pKxXVjMHAqAtMNYYowRz8k8emE5A/ErBHapZAh6ooQDZ0KQ7lpesUTy8VeHOq37
	 Yw/U5w0BExY92KnVZuzYoaztAmiDrJXPt3O2GvsPsu1bFxfCe+qwc0nKARy0BB8Vxsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHIkOJpP;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DD3606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHIkOJpP
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-389abda70cbso2081240eec.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563922; x=1798168722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zf6edHXZ2p3YubPsCA8l79JGi+vJV3ODL0JbnpwvaQo=;
        b=uHIkOJpPsG4WgDlJPGzMFGgyl2o3+kp55i5oDskG4gPz1Ls5aUkdsJJqrtJ0WfQAj6
         vmup6+qOkvezuqNt+U56Xb+gyq/SA/WY8s+Khb0VJxcTzfcKdkt8n2NXpw1BA83OPLEL
         +qC5ouBAZX20HKAOHwafDUc/AK3MIYY62cuAgyv4mFYFAxXPsUNbOegfNK4ShUcuV9z5
         sEKaA/0FwCs7zeu+XwmBO5k6S+l+20bGWfOWoCQKYvX2rODIhuyO/XCDecpCCpybkGH7
         6+W0oKvhQ28SeuPRATQFCp0Vn1ke1tSYn5TAjCHn81vZ8ubbYwdsUwOh3HJ7yewrnTOZ
         RfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563922; x=1798168722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zf6edHXZ2p3YubPsCA8l79JGi+vJV3ODL0JbnpwvaQo=;
        b=eRQm6fDSxaKhoJeGrIq8Bg/bCtAKZGKIdnYNeqUxkkxVd4PiXcK2wKd4eq2g1edejv
         P6eInxeGTReh9yNZOt9wypAdHJPs8z7gYiliSvH/6GCcSUmBKXcK8ycoNdt/C8P2Iep4
         uKopekjGjnyiyErbsBOAKBHGZ0qrDMQsMT5D1hg0FKbOkNLYY/+zNyWj8FqPy+dxmpxB
         EmBEnKuIB2KxPNBp85R1ePJUoxUzxziI6P4DEJC41kn1mtGTK4hnhra6V5soTYA7NOOS
         keEfl3tSXM95eBDSnM54poyXuzcVjsAt9UulsLMu8F8JM0CGj9UeImPjop3roPDiG2mg
         e3Xw==
X-Forwarded-Encrypted: i=1; AL+hErG+BrDJnjanEw8fsnWrUBOKkBc2LtacNwPxw1mZ5BoRpNPjphOruFUC1QwZpw2TkPo8MOw8SQjurPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uECuPI0gKUAWmyfg890UDi1+4W/auLbdt3ilsfRck0wf3Y1roLl
	e5ZarBLFef0NZiCspb5GISI2MIz3rmLPEb4a5LaAmCzVvxSv3hqvK10v
X-Gm-Gg: AZFdTZfTIQVgxEs+q9xcRRw30YZinAiDmIGosWFg8dZHBIgPdOu62+oZALM6xmn25eP
	q9rzC2Am6VKOA/3ro7/WRq8QAvuGOxdCtvLnXaL+LCtTcvifIqZsEHgTpfDqY/+n6K8fympqFp6
	E+A2RVglAQQGoNYM2FwLHiFBs/Gb8aV4XG02lJgnzrTwFeM9SzvfMVhwmzPMJmB8M5Y7A/RULxa
	TwgBu5rW0SQMZwvxZC82G2hs2WawMwdl35h7W5Kx51gv20PYc9de4VtI5lfHsjbwqK8+sG11lfo
	7Xu8xuOLWzZ0xb0RPWZD0PeBsb0Es1rTSfF3PgKRGi8q/7ffFqAlurBwMxzM/Nx+EE1CDWDYudt
	G0psfd1fSgXjhDvCVLW9MTqztMs5ywO0DDicHcQt711FApFa7sdavPLVqqMfiR6fzwKzUfsvD/y
	iMNAlTGxKfM2B/XoJ3ehTMalNb5ihuniolm6Qr48C1yETrQ45SkfXzVo3ka/+QekNKYWks+44zu
	+Yf6YolFkWjvYE0C53lMOSSYLCuBkI5FbM1Kwg5x5Lfz6k8LDHTlc48YeQZZiCsyNp8Y2JF1OR8
	L22CHaLaDmwReB5vHT0arQ/J8ouAszAuju+z+oeRWenuYUUck7KGq7w=
X-Received: by 2002:a05:7300:748e:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a84d4fec7mr881619eec.7.1797563921497;
        Thu, 17 Dec 2026 19:18:41 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm18099640eec.18.2026.12.17.19.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:41 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH 0/2] PCI: mediatek-gen3: Fix link training delay and clarify DT speed handling
Date: Thu, 17 Dec 2026 19:18:32 -0800
Message-ID: <20261218031834.2719139-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This follow-up series on top of commit 78b62050105a ("PCI: mediatek-gen3:
Fix inverted max-link-speed comparison") addresses the issues Bjorn
Helgaas pointed out during review:

1. Use the controller's hardware maximum link speed when calling
   pci_host_common_link_train_delay() if no DT max-link-speed limit is
   configured, so Gen3/Gen4 controllers do not skip the mandatory 100 ms
   post-link-training delay during probe and resume, while preserving
   hardware register defaults in PCIE_SETTING_REG and LNKCTL2.
2. Clean up mtk_pcie_setup() by using a descriptive variable name,
   checking of_pci_get_max_link_speed() explicitly for positive values,
   fixing the missing trailing newline in dev_info(), and documenting
   pcie->max_link_speed.

Yanghan Ye (2):
  PCI: mediatek-gen3: Use controller max link speed for link training
    delay
  PCI: mediatek-gen3: Clarify DT max-link-speed handling

 drivers/pci/controller/pcie-mediatek-gen3.c | 47 ++++++++++++---------
 1 file changed, 26 insertions(+), 21 deletions(-)


base-commit: 78b62050105a27f8a7cef9834334b6ba0f2d2f0e
-- 
2.43.0

