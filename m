Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006521;
	b=PozogPNivXmW9RhsJwIn9HaYMCRNniqU21Sns4lSIbKDoYGxZRijcfswJjRLGEKlE8YO
	 1x4FL4XAQlSuUsSHkjNpDHUgYrUw4MiXmNoiIo1JHELuTfU+3+vdImtSYPGlmXMVAZrNN
	 5xfLqOEI7px25I1OHfBySj0ndUluxRTsfE/0ytan6gaMU9qQ3jASyWDPGgTylp+wAPuja
	 ciBRRwoifW7iQZTY1/TOux6D2ld7jfnBaHW42ummtsiCRQpYfEghgsFPZFVkXc0HWey8J
	 pg+Bjdd/0RtJfnSutfg9yE3pAwr97cflFD1w12GDokGZ7MDr5yTvxkIzVUVENylwqeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RCMyzxgqrJ5dK7suXQ2LMIOmPVTidGsFQSdRGaCH58s=;
	b=iGEP9+/oWYoth+uoU9SO9OY8I/XQUbfonjDPsGrjIFTB0WbWyC6924B0IRb6XiRBJ1SP
	 VAOW28kCjCNB9MjaYvhemn2uuVG47MdqbXr+qmOJJpjXINFq5FKMs8ekd3fIw0tKPniGR
	 1rKhNdnHnIJLN5cNqYjU2RJC0T3RD1rqD8oOE8B5luWLR3ZlMl8DLom43wq6pioZpmLgB
	 8JvHrNOT5/dwJFyolbisk6pHkK6ckDg3Z4FeoMULEAT2V/IDPwHhizfrhS+tL5rKo8uHh
	 1Artgb2rJnMfkVWmjdnEdH3FK3jrG7ZPO8couFtRlrutfIXI96FGywlWzeMfStkfh1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqRvRO8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB3E606A327;
	Fri, 11 Dec 2026 16:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqRvRO8c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDEC51F01563;
	Fri, 11 Dec 2026 16:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006521;
	bh=RCMyzxgqrJ5dK7suXQ2LMIOmPVTidGsFQSdRGaCH58s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LqRvRO8clD4SwSiLBgV0V+FiTFTjYh2WfUFhO5fg3vMPDDjX45w6HgrruDH6lvF+5
	 tMOBc9hBvHN22oYQ+AvozaGwGkdhR9yyLdjvGZi/Cta6FeP8fJtqoBKIhOzY9nSE6v
	 5WAHAqtGE+fw2J4tjVWicQnn5jxYuwWpC14nmiIj2mKt6/pe/LyG8UVvOKPtApTGPa
	 u892uB0wHgJIxlF6sFiS7zznMNLzvQzQSDpipyUhfD/LlwL7vYDBrfrFEhWCK2Xo8v
	 rgG2dLZYkHDycqHlPJA36c+q6IAMptZ8Q6xZGigltFQnMXeH/bE0dd2NgaiTcXFXF7
	 n2g+CXCAKh6KQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/12] PCI/TPH: Use unsigned index in write_tag_to_st_table()
Date: Fri, 11 Dec 2026 16:26:15 +0000
Message-ID: <20261211162734.32596-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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

