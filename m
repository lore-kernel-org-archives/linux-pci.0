Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027903;
	b=yiDfZgA36TU5y5b7TRyMqM6ML8Y4UwlqpDODT2LTkj8v/gNifiEG0GmxwbuGErkf5jVC
	 0mle0pNXzSI9e+HXZDIXTO2/UZrRnuflZnMC8eBnCiNPHHBMgd2to9SNygWMwytWx6If+
	 NMnfy7uiHbpE5IHktVck98rQmHAP395N/JUPrx5dz5HwrXgmxNVJyggRMHqWzl0KrPLOX
	 EDbqwFiPLknHGqk34Rn7wI9QfV4ok0MAo2Y9dcgE9wY0afD9ITiebxfUkNDarVII846f6
	 0XoQRIdM3O3sPP3PwcjYawQOcAYzSr1KVb6azGUFTV7hO4eDpCTlcUm3hAf/RGvKSOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3u1cIiOi5w3HQjYIudr1dd0BSSz9lH07PcRcW/D9Nv4=;
	b=b3QUIMvgI1lJeoBUB7deOPRWiNnitvbNpnWQ8vgFO4pa4dfZWxI+ES4pRvSITnGCDCWZ
	 aQPuWYIyoQUeURMMK6772JFwYxe0yZBEJWOAbGokb2cQ0Jr58kjSB8MPlybmr8WXAbwef
	 I3r60c5hwSempcaLiIU5fJ5GX/WH9q5ZF5vwe8L8U9hWpVux1y9zZwOUSPDMYgQnnKZo2
	 GtIyCntJfj8BLM8/A64To47bd1Bi1o5yKYcIxUVUKsQBd3GVS2skjFW6hARowH8hZenAC
	 6jAPm87/hDRpDXyL2oyodd2WIxsB4hezdX3HC+vwu8I5/d59prCQxwJr4cYfDWO77UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7BvveOL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE590606A31A;
	Wed, 23 Dec 2026 12:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7BvveOL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22B551F000D9;
	Wed, 23 Dec 2026 12:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027903;
	bh=3u1cIiOi5w3HQjYIudr1dd0BSSz9lH07PcRcW/D9Nv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7BvveOLDiRJ6Jn9GmDBmcUVfv8v3giR3YalRuFLxxfsZu+7apTNV9xFuWyePR+cp
	 lF5Elxpw7W4UxBPPDQHNV+CDDf9mR2E3HAgp6yocYDyHlPOweVK0g15mykAqPl4hHg
	 kDMlpkK7xAcSPEFfxKNhRk2fWA5rOuBVL2aOCB6pAkNFq+VjMFwETEdJ7tMj7YIf1H
	 vGZTVziDV+/stiWpslbKqEul0pn/jZu+bvLNhXysqlt/fsGmXfzxLpT8ljg8l8pzRA
	 +cDn8Cx6MQ3UTM1OXxZMM8QjBlPf/qcNYMxCLhCK5RSt846iLairH6qbln0AwPGQVf
	 zxCtfY7srT6bA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] PCI/TPH: Use unsigned index in write_tag_to_st_table()
Date: Wed, 23 Dec 2026 12:10:18 +0000
Message-ID: <20261223121058.1406652-4-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223121058.1406652-1-lee@kernel.org>
References: <20261223121058.1406652-1-lee@kernel.org>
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

pcie_tph_set_st_entry() passes an unsigned int index to
write_tag_to_st_table(), which accepts a signed int.  Values with the
high bit set convert to a negative int, bypass the index >=
st_table_size bounds check, and write to an arbitrary PCI configuration
space offset.

Change index to unsigned int and st_table_size to u16 in
write_tag_to_st_table().

Fixes: d2e8a34876ce ("PCI/TPH: Add Steering Tag support")
Closes: https://sashiko.dev/#/bug/linux-c0cda2b3-557f-4d2d-aa9f-9e8e3e989909
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/tph.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index 4d064b86befc..cf75a76844d7 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -217,9 +217,10 @@ static u8 get_rp_completer_type(struct pci_dev *pdev)
 }
 
 /* Write tag to ST table - Return 0 if OK, otherwise -errno */
-static int write_tag_to_st_table(struct pci_dev *pdev, int index, u16 tag)
+static int write_tag_to_st_table(struct pci_dev *pdev, unsigned int index,
+				 u16 tag)
 {
-	int st_table_size;
+	u16 st_table_size;
 	int offset;
 
 	/* Check if index is out of bound */
-- 
2.98.0.rc2.307.g244b56dba8-goog

