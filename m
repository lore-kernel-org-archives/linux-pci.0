Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944279;
	b=GQL9OHworCdp3J/LaMSYbRzdFrdfnyju/qzUB8pm0cUBll0Fdz1kU9d9T88eQPn+juS6
	 XLROJI5hOpA4zNijcWCEli3dt64GJORRSeLbdjAgJrkG9gFTHZeixX2UF4xR/iN1EBsx8
	 cCtmvn06esaKNAYs9e0qe269o7jtqsWWPBlB2mjetSlE2ENC0SFo5yvK78xGlMBqmjrcP
	 C7HR0ohZsXQ5KA8Sh1zZxS/ghxSNp9UCb5jZa5yqNWybINrVUQdU3YBCOht7hUST1/C9P
	 vlQ8yhQYnVGesvQ7EkphT/IBBJU6pmOTHyQRcJbw9qqJynaYEGIrU9s1oYotn1rpAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TN6h6G874+w7TENeMS3x3bpRLPcU5n+nrLSzwB3HNqU=;
	b=H+fPcKMTZCwqvaeZ0Gz1GhwJjGDMOdwNbDUJFzl9XNTaTVtCRor9/JvzB94bXkM/9tZC
	 UC4VgO5/Z7Qvi/sWKSS2TS60uVZfXo7RLfQjzOMV1CFlpDcy25OD8ED67eiGQJxvXdMvs
	 JkU3qb7vgphBmuwadlh0uQxAL7Yl/BADchOCtlKCksupt2qX1hAT68TSDKgc+DX1DSBI2
	 cK3hwtpbLhoXa3gRNUJEgQVhaKecH1q6vjhS4mjVulNnBNsaFwAO/RNAnhHljYbfRN4IJ
	 Cvuu3rM77q3wTylofs56LDcLDPZbXrRWQB7e+EXLij/tMm27pOO8rkqrdmdmhuCGBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLBoOCAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F31A606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 12:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLBoOCAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708F81F000DA;
	Tue, 22 Dec 2026 12:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944279;
	bh=TN6h6G874+w7TENeMS3x3bpRLPcU5n+nrLSzwB3HNqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GLBoOCAhkZ9dHIuR65gIcJU8LtfkhIvNZ0zMXRCUkgRGe9D2Hb8WH94aREtLZvdEC
	 A1+oI/L7XdNMOoW+CiHfMiki+nwNcTX22xK091yD04+NN6nSwWlXm7IQvUYxtaxGzb
	 znyd10BL3E5yIYvou0zDYngpl0LHWLkVhBxrbrHq1Y3cuXAt5bxU7I5Rf6yh9By+Ox
	 rqH8G09xfnPW8sRT12JSdjyoTyrO+7OH+ktR/fX/gE+cQGe1w3Jl/TfHiLyqJg8Wde
	 qEEcJ8OqnoVFBO8p5A7Ey0b6YD8mCOltZyzB5LG7I4+0lWIkEoNwNaD9lQ7M+JQOaC
	 veSbZ0Y1V2rMg==
From: Philipp Stanner <phasta@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH v3 1/3] PCI: Deprecate public devres reversal functions
Date: Tue, 22 Dec 2026 13:57:37 +0100
Message-ID: <20261222125739.777603-2-phasta@kernel.org>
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

The PCI devres API has become a bit inconsistent. Devres is intended to
fully manage the device resources automatically, i.e., they get released
on driver unbind.

However, APIs were added to PCI devres that allow to revert another's
actions. For example, pcim_iomap() creates an automatically released
mapping, and yet pcim_iounmap() exists to *manually* release it.

This has confused users in the past. Some ended up freeing resources
with said interfaces manually in their remove() implementation, despite
the entire point being that exactly this is done automatically by
devres.

Nevertheless, sometimes users want or need manual resource management,
for example in suspend() and resume() paths. In these cases, they should
fully manage their resources manually.

Mark all manual release functions as deprecated and tell users what they
should do instead.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 drivers/pci/devres.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/devres.c b/drivers/pci/devres.c
index f075e7881c3a..6a9603a20d71 100644
--- a/drivers/pci/devres.c
+++ b/drivers/pci/devres.c
@@ -522,8 +522,7 @@ static void pcim_remove_bar_from_legacy_table(struct pci_dev *pdev, int bar)
  *
  * Returns: __iomem pointer on success, NULL on failure.
  *
- * Managed pci_iomap(). Map is automatically unmapped on driver detach. If
- * desired, unmap manually only with pcim_iounmap().
+ * Managed pci_iomap(). Map is automatically unmapped on driver detach.
  *
  * This SHOULD only be used once per BAR.
  *
@@ -565,12 +564,16 @@ void __iomem *pcim_iomap(struct pci_dev *pdev, int bar, unsigned long maxlen)
 EXPORT_SYMBOL(pcim_iomap);
 
 /**
- * pcim_iounmap - Managed pci_iounmap()
+ * pcim_iounmap - Managed pci_iounmap() (DEPRECATED)
  * @pdev: PCI device to iounmap for
  * @addr: Address to unmap
  *
  * Managed pci_iounmap(). @addr must have been mapped using a pcim_* mapping
  * function.
+ *
+ * This function is deprecated (at least for external users). If you're ever in
+ * a position where it seems useful, you should manage your IO-mappings fully
+ * manually, e.g., with pci_iomap().
  */
 void pcim_iounmap(struct pci_dev *pdev, void __iomem *addr)
 {
@@ -598,8 +601,7 @@ EXPORT_SYMBOL(pcim_iounmap);
  *
  * Returns: __iomem pointer on success, an IOMEM_ERR_PTR on failure.
  *
- * Mapping and region will get automatically released on driver detach. If
- * desired, release manually only with pcim_iounmap_region().
+ * Mapping and region will get automatically released on driver detach.
  */
 void __iomem *pcim_iomap_region(struct pci_dev *pdev, int bar,
 				       const char *name)
@@ -640,12 +642,16 @@ void __iomem *pcim_iomap_region(struct pci_dev *pdev, int bar,
 EXPORT_SYMBOL(pcim_iomap_region);
 
 /**
- * pcim_iounmap_region - Unmap and release a PCI BAR
+ * pcim_iounmap_region - Unmap and release a PCI BAR (DEPRECATED)
  * @pdev: PCI device to operate on
  * @bar: Index of BAR to unmap and release
  *
  * Unmap a BAR and release its region manually. Only pass BARs that were
  * previously mapped by pcim_iomap_region().
+ *
+ * This function is deprecated (at least for external users). If you're ever in
+ * a position where it seems useful, you should manage your regions fully
+ * manually with unmanaged pci_* interfaces.
  */
 void pcim_iounmap_region(struct pci_dev *pdev, int bar)
 {
@@ -825,8 +831,7 @@ EXPORT_SYMBOL(pcim_request_all_regions);
  * Creates a new IO-Mapping within the specified @bar, ranging from @offset to
  * @offset + @len.
  *
- * The mapping will automatically get unmapped on driver detach. If desired,
- * release manually only with pcim_iounmap().
+ * The mapping will automatically get unmapped on driver detach.
  */
 void __iomem *pcim_iomap_range(struct pci_dev *pdev, int bar,
 		unsigned long offset, unsigned long len)
-- 
2.56.0

