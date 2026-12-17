Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491235;
	b=qT5XScCbBDfHy/aIfL496EXXvQwOzN/WbJSxfuCCTw6VQg1l+iWl6XPvQbxvtfzg2O4R
	 wxjIHzNI6TRqptqwyC3g+/UsaHnxbd1hSh63vAe0Vhl+HpezVwJox3m/kod97L6R7x5Jy
	 3TFxbIpWgtWFaMl45/wlX3phmgTP9o+2Og+35VyX36ZOx47PNETI/33H8iWsnyFFdsm8f
	 ATpPkGAxY1Ug5MyLTzEHcCdzah4PF5P+Vo4haVigXxZH2wq9Ro8EAdNnvX8m2Kgpl+Gop
	 H1BpCzik3AamZ6WEnm7GLvhq8wLNobiMk26OX+2+Y1o2Ua4inv7SL8H2NRJ79NdHwzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491235;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5wxTlfX0Z8Pm0TRrezAzhQF5u7whro2LgU3lUmteYg4=;
	b=Ch1TM6nrMfHAFekQ9tkKSWRlY9lmX2oEKiq7lu7qi3oTKPA6ytcHh6V2O0p90CnoSSjx
	 QEgWYi1lkUiSzTGWgHRlXgi+6ttYvpk3+ZX5eH0SZOMJVhd2/19azgi9+e3v5Zjyjulrw
	 tO0d3eboItk2TAUtKSQ2ykPC+oTaodaworj/WQLl28vtWxUpPmD/aoJ/+7yS3hYoyEXEx
	 J0/k0kQLmBE+4ggA5ROakLqiJbeRiT0hl8Ajg2zTFr9E5o3dVCj/lVBqhm4wLWQlL7nhM
	 78wKkm9JmYztpZnQPpQdaBUUThD1QqJHVAZWGv34BH2E2YCKLQ3EOJkrwqf+iVMK12w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793BF606A31D;
	Thu, 17 Dec 2026 07:07:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27621F00936;
	Thu, 17 Dec 2026 07:07:11 +0000 (UTC)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 0/3] PCI: Replace whitelist/blacklist
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Leon Romanovsky <leonro@nvidia.com>, Hans Zhang <18255117159@163.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 linux-kernel@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
In-Reply-To: <20261210232256.2020426-1-bhelgaas@google.com>
References: <20261210232256.2020426-1-bhelgaas@google.com>
Date: Thu, 17 Dec 2026 12:37:08 +0530
Message-Id: <179749122816.62896.196876188821760265.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=423;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=+1SUyclLNFIrjyd95IR5ZUce2hgVTFxkoe4Ci/CtTa8=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI4oepVrjBAPkGor8zzmxJC4Gdaji+hmNGDecF
 fIRRDvexd6JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayOKHgAKCRBVnxHm/pHO
 9b4VB/4orBcrwrvuNOj3WKzJKnHs0v8hijPflcopTQFg7GmK9T9k51LRsa3JPTalMKMPLHI1zC9
 7118HB2fUJuC90h9b0r2A/FEI6S2TeTo5eBp/MPzI9CT9esdVPsIE6ve2VaZbl5kP0zxLnpKUL/
 TxOmu4v4PeKDk+ZCcEWZfodsfcsmYLY4SFslKMmn382Tb38LdRScOO2Z9FqpEw6Ba7Jo+w9S76M
 eMWc3m6qhYex9OsYoI+z63fmw42mcksJyPJwHo/lodm4fSPx7G6u7X6RJxa67IwCnGCY9bVBl2q
 DAnqrBB+RWHwt1+Gb/pLpYfRhCxJHlIZQ6oY6WotgIn35NlN
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-10 17:22 -0600, Bjorn Helgaas wrote:
> Rename whitelist -> allowlist, blacklist -> denylist.
> 
> Bjorn Helgaas (3):
>   PCI/P2PDMA: Rename whitelist -> allowlist, blacklist -> denylist
>   PCI: Rename whitelist -> allowlist, blacklist -> denylist
>   PCI/ASPM: Rename pcie_aspm_sanity_check() to pcie_allow_aspm()
> 

Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani


