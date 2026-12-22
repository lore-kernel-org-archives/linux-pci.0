Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944278;
	b=OT2fU6T59lEnE+XtDMmbAEm8kvUcrkkZSVCqffXFhU6Hhdq5zJGtTyZ50roAmWUzr88F
	 IG7OdC3AvGkylNS5BoXlaJizjE/QqioaFSbCO4LA+LLu9Bt9b1+VTSBdIdWepmfhD1/Ck
	 rpBKdapF3mlpJNIZI06TkHdvwfZli3boS9f3E7w0vfL3dNA59X4YitkeA43vMEEf/GP9F
	 c0S4UXL6Zz4qXtkyKo29ROkL2iell+AY13JkJomDkEUTVANsEZbqShS31iEqIt/8SVAGP
	 ylDZEqlE2QVvRyEh+EsQryFRTcgVIoX5njVbge90NtpYGkTyTkcLvZ6PmeL46fq37xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LlsiWvi/6g7B3+CkqqAfW0R4NUG6e1hcnKorcsfox4c=;
	b=DT+4RCtJBHyMv0DDfc5tFfKd7Vu1+VwQGvxfodQ0Zrt3ZvPqvIaownTnJnvdfXcizkl4
	 WQgFBokGQ58GcVb/ojXUh6vPPIQkYrqqn/lGxrTWHUOrdnUSh2FRB5HespDtIiszOANIb
	 l2lSg0c/2Pv651L1cdWVhFUoAdvKP9Kac5hu4Jk8zK1CxOwwLMOMX1j8zfaGNlmvv6yET
	 pyCkkcw2iilA3rpJ6Z6qWShTT0wfb/EyTzDXcjVCFEOURr616OqPRh/FjTs6WxQgeSkzH
	 CxiXCfYKQ8y+TR2klaNQXw/XTDei++Ozhfb8HVr0N+4B8inzWPN76Nz4DdiDruSejmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlz5u+2s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534C6606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 12:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlz5u+2s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F461F000D9;
	Tue, 22 Dec 2026 12:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944277;
	bh=LlsiWvi/6g7B3+CkqqAfW0R4NUG6e1hcnKorcsfox4c=;
	h=From:To:Cc:Subject:Date;
	b=mlz5u+2sz9mj/Qus6dapXURdT5zq1SDqVWpfz33zur/FXDNqQ9IiArQN9sWgaKs0b
	 /W102ZFOA7sm2kQitDOkXXU0EyC5t1XaCV32XA6Xx1q+4Uo5205NRxl/Q/wkX/RBi5
	 taG9EDqXsPrHEj1k86MljxwplugmiwJJ2URtwUYWbvxnQzFP7DSD2pJpBl06QBk8ck
	 YIFMiKHDh24jR8pgD0MOWbg0KifSeALuErT4ev5i3oEINEFSBJMx7p/sWOmk0xnCgE
	 F7uzSnYsJOi8hTCQvgiRLDqoIrDIBiyafOqYK7vxQumTXnJ3NPsvjFKfXnwdBm9M5c
	 ZGziWnlOU6P2w==
From: Philipp Stanner <phasta@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH v3 0/3] PCI: Improve devres documentation
Date: Tue, 22 Dec 2026 13:57:36 +0100
Message-ID: <20261222125739.777603-1-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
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

Changes in v3:
  - Fix up forgotten mentions of said functions.
  - Add a hint about the PCI core handling power management
    automatically. (Bjorn)

Changes in v2:
  - Remove mention of forgotten / non-existent functions.
  - Improve commit messages

Recent discussions and bugs [1, 2] related to my past PCI devres rework
have revealed that drivers have a hard time understanding the purpose of
the managed pcim_ API. This series deprecates the most confusing /
inconsistent functions and adds advice on which functions to use.

Based on master.

[1] https://lore.kernel.org/all/20261201-s2p-d60-v1-1-d88cf22132ab@mbzuai.ac.ae/
[2] https://lore.kernel.org/netdev/7ca512d133f7a3bcfe00e9b0b2af5fe5f147ad77.camel@mailbox.org/

Philipp Stanner (3):
  PCI: Deprecate public devres reversal functions
  PCI: Better document pcim_enable_device()
  PCI: Deprecate pcim_pin_device()

 drivers/pci/devres.c | 36 +++++++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 11 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.0

