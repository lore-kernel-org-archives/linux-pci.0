Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944281;
	b=Sp5YRy4VQc1AnVkFRjEnKeFA/nwRTW3D+5kN1OCZN1yEhXiZwO/yTsXOv666dhRqpeZA
	 +VWJQ2VmJuMTxsp0H3ZFgu+54pohzayPlOXqpQzynW++x4vwWMbc36kNn6HEQfQoi5SlY
	 J33Z3SBU/YtvCOp3IBGLujWmny14B8j7H6f6znI6GclPwRcRBbKC6LEUGPdiByRcxA8Ht
	 YcsFUQm3IDy0RTYopCoJggGMivY+yrqmhwGZnbfStdw7YKqyQlNBiAad9OiV0eojLWrsv
	 NvWcY10Rb5uUcmbOOmroxduFVcJXtE2qhtTX7eEssOfMXYn30u+IRUBAxP2440EYDvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8oDG/sYb22PBC4fxEoFXDLMtjSGqML/jp3440vwMndU=;
	b=sqjwSMwt3tx/0pSf6fP8mrYyo38TmhVi0Llp4UWgUnb+0V/hFy9LV8nnBw7qtntLsElO
	 95g2GFDqgiPT/098y4qeZHj8YB9lRv5O/k4a/JVTrSpizdK132yPm7QCyRUXA+GElwmAu
	 Icsw6brUdzynuoPzKHiWTkvQB+WJUlni0/EYesrFY4mnLwsvv3vZfbuLKuNkxIn0n1qx3
	 0NJXIHMnTom7+31/9BFcwnQqNfiLeuZaAeq9n7JDHn4lcN2ruiwFdQzFsb2LXsuFGUx7p
	 fFAYcE/3ZZJjdkR7Y9rml9yae0f/ggiajfW71cD88i1uak0QEvl9MAJA5SzpS98U+Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tqec9tMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055BE606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tqec9tMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5B31F000D9;
	Tue, 22 Dec 2026 12:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944280;
	bh=8oDG/sYb22PBC4fxEoFXDLMtjSGqML/jp3440vwMndU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tqec9tMrijbJU0NRQDxWPnUyiqwGws7LmUCT+0b/5TdWPYoXUX33TWGs3r+KBOr1Z
	 BJc1BW8qzBqyP3yH8v9zBkOkD9Pn3E1+PKispaHCNyYarKm16i3WNikzPXeXHJQ0eC
	 UwbVOvv9ec+/p6EWHZdd+fJSVFICmxSlNpK+ZyxCZmAKnPIEZ0hs7bWUCkaL/RP02t
	 iUi7z/R1rY9qdZLhPX8Kt2/S+YDX+blWYkW1HGXf2TcgmSN076taIdo80owoZz7n28
	 DrXkU4aVcpPbqCwF/dBwK6e2/3c+PbK+iLdRqwmRRczgL+CFXTOjpkgp6Q67FOuIYJ
	 ngUyagFa8Tx7Q==
From: Philipp Stanner <phasta@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH v3 2/3] PCI: Better document pcim_enable_device()
Date: Tue, 22 Dec 2026 13:57:38 +0100
Message-ID: <20261222125739.777603-3-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222125739.777603-1-phasta@kernel.org>
References: <20261222125739.777603-1-phasta@kernel.org>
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

pcim_enable_device() enables a PCI device and registers a devres action
which will automatically disable the device on driver detach. Users
should only use it if they want to fully rely on automatic resource
management.

Unfortunately, users often get the function's purpose wrong and
intermingle it with manual calls to pci_disable_device() et al.

Better document what pcim_enable_device() is intended for and when it
should be used.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 drivers/pci/devres.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/devres.c b/drivers/pci/devres.c
index 6a9603a20d71..fe69c8c96a4f 100644
--- a/drivers/pci/devres.c
+++ b/drivers/pci/devres.c
@@ -364,8 +364,13 @@ static void pcim_disable_device(void *pdev_raw)
  *
  * Returns: 0 on success, negative error code on failure.
  *
- * Managed pci_enable_device(). Device will automatically be disabled on
- * driver detach.
+ * Managed pci_enable_device(). Device will automatically be disabled on driver
+ * detach. You should only use this function in .probe(). It should not be used
+ * in places like .resume() (for generic power management, the PCI core takes
+ * care of this sort of thing already).
+ *
+ * If you need manual enabling and disabling, use pci_enable_device() paired
+ * with pci_disable_device(). Do not mix them with pcim_enable_device().
  */
 int pcim_enable_device(struct pci_dev *pdev)
 {
-- 
2.56.0

