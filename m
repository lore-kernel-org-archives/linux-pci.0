Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179258;
	b=rGN+vi+xNbOUBztMzpC6t6DU3PfkyYX874hIn2c5GSca2FvH1oEbdd7hmj3PO86ycIt1
	 fGDyQMIo8Tzrk0KxG002o8dh0ANM/cltiYoHq3FPJuMZEdFT4WQO5sclIOH67KxtYMdVV
	 o8b+LW1AlzJ0S60depDc6HAa5EXA4ifNMQwdazo/cdVgelYjrM9cNYr1/rxnXww2BTvzE
	 Qo6BlPj6Spgjdw16jESSF4aX29eRO+/w+QRkqMKPd0B07qp5sFXIkTQICqZklTUIHS7sd
	 Hh+G3kul0C3z+BVxH937maYMJK1Sku68FAa+Q2rA82am+aexM1oLajksrJHYESH/tYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0ppsFWaj//bFKSbma6Dc5JJdaZcvii/ddRd4cD1JzCg=;
	b=EdQro2mn8tNSIL5LPhAK/BDDzFGSdPwNKByZvCleBzmOLYcNVy7b5CzuNIuWFbVNnzJr
	 T5PG+bhyvg1KpBm6Rrglfy6YXVGj+UNObvnHJNFJGxoJE4mHsd7+moZsK6oHUVm180I/t
	 VwDKo11BO/nINVHqCPmIR2tqv+XxZGuLfe22lcRFnFRzF+WcAq9Gx4HxYrNZKUFjVf8NL
	 xztO7bXN1y+3OeJ+ScpSA4+BlfSnp8IiQ2rKycpX664vz7exKpPchWEFV0trFHO7RflX3
	 v6rC46i0DmQNh+A6XRyq6MYt/9fEnoYInMficXsOob8zLGyTryuUjPvPxGUsrenUv4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kT/t5kTP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF72606A330;
	Sun, 13 Dec 2026 16:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT/t5kTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC4D1F00936;
	Sun, 13 Dec 2026 16:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179258;
	bh=0ppsFWaj//bFKSbma6Dc5JJdaZcvii/ddRd4cD1JzCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kT/t5kTPVHxkd5XZBolROZQwH8ZdZExLvvT7U0SFNnCSTfockq+kgnoY49F7lzoed
	 yhMYSDXXcS1VkT66NDvNKGNrv1scF58rLemqte/FLCHaKZRqpOUbCTi4fKemycXp4r
	 cZYEfK8aLnoTKdBHAWhZ8VX+UsUIHf6UnMw0o3+2bpZhgCqPV9WvoKFtL2UtJJM1/M
	 AiLLHabrazAhn/udIbsdvNE8SNvOcuC7CIjVqbJ54xJSwKQYmd+2TiP5wBtS1ux9UP
	 NeSsMvNAn7YCMmw3SqCmGDiRmmBk/VyQyXOIIJZJlGALjQWHXNH0iXt9qfTrBrWlI8
	 GsLebMXABtTSw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 06/11] PCI/TPH: Use unsigned index in write_tag_to_st_table()
Date: Sun, 13 Dec 2026 16:25:02 +0000
Message-ID: <20261213162627.3282537-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213162627.3282537-1-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

