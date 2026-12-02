Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213043;
	b=i42qq+DpH2Em2Y8V3ulk45m/b9mKapDiChPoyY/iwRoC/pRWOmd/Lvfn818SuSA1rrfq
	 6W238rnJKWTFmfrcjT+M7ekIXs5vRSMV2A6gOICxthgTBfor8MkZ3MFh8iLp1V5a+TMBO
	 6sjsfqkgnrKfHhpYC08VgQUte6+2vMgM6kkxUSoEOklqwZx/AsstVm8xV9F0C4NXoKH5W
	 XmGOgLEOeam0gpdGvEPFg+f5HIjhg//eJYz+iigUgEJv+NepjxvO74l2T5rOcetDOa58v
	 dySoeNMk993PdEQbHnxsjlxorqffOSkUvp06THoXDEqPOG9ee7wLRb4Yw6k6owNoxcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213043;
	h=DMARC-Filter:Received:Received:Message-Id:From:Date:Subject:To:Cc;
	bh=N4pmg3fJPYulsepP9p4vkvihHW7AnDoXvkDG7hUsOxI=;
	b=DBr8Ywbk17vEjFxOS2irz0osgOWxgLTRo+1dk5WJBqV8az9qOs1Ps3hntBEpv7ifMXMx
	 XIINiapD70tS7TCFejqGob3SuoGMBM2R/J2zK0z/snhTmi2t6mzuVLnQJelkbtf/htZe6
	 sDEKDdqYImcUL5dsxA1xblSdDk/tkAJZTjd3KHvtN/qUY20cdniZPZ9WqJQ0JgUe0DW3S
	 qDPi5BYe/WYfeaFVtGd8WWs774uvkb6gQqf8Ofz76KxlJzHFqJMO9xo7m7y5yPbJLBfLB
	 54xFBe3M5y72/J6a8KZaNjdvyNIH8e4jtIPdXADEZwby5omAw/0ll0rLgGzcRmhRPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A14606A336
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 12:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A14606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 28694EB6;
	Wed, 02 Dec 2026 13:04:00 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 098BE6029BC3; Wed,  2 Dec 2026 13:04:00 +0100 (CET)
Message-Id: <b52d25c02c4268d2f832b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de>
From: Lukas Wunner <lukas@wunner.de>
Date: Wed, 2 Dec 2026 13:04:00 +0100
Subject: [PATCH] PCI/DPC: Document spec update on Surprise Down errors
To: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org
Cc: Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Yazen Ghannam <yazen.ghannam@amd.com>, Sathyanarayanan Kuppuswamy <sathyanarayanan.kuppuswamy@linux.intel.com>, Keith Busch <kbusch@kernel.org>, Maciej Grochowski <Maciej.Grochowski@sony.com>, Sizhe Liu <liusizhe5@huawei.com>, Yicong Yang <yangyicong@hisilicon.com>, Sourabh Jain <sourabhjain@linux.ibm.com>, Oliver OHalloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

When PCIe r1.1 introduced hotplug support in 2005, sec 3.2.1 was amended
to state that a transition from DL_Active to DL_Inactive must not cause a
Surprise Down error on hotplug ports capable of surprise removal.

But when PCIe r3.1 introduced DPC support in 2014, sec 6.7.6 was added
which states that:

   "Async removal may result in a transition from DL_Active to DL_Down in
    the Downstream Port. This transition may result in a Surprise Down
    error."

I raised this contradiction with our representative at the PCISIG Protocol
Working Group.  He noted that DL_Down is likewise nonsensical because it
is a Status Output, not a State (sec 3.2).  The PWG recently approved the
following new language for sec 6.7.6 as erratum B157, which will appear in
the next revision, either r7.1.1 or r7.2:

   "Async removal may result in a transition from DL_Active to DL_Inactive
    in the Downstream Port.  Error handling for this transition is defined
    in Section 3.2.1."

Commit 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
changed the DPC driver to handle Surprise Down errors per the old language
in sec 6.7.6.  This was needed for AMD Epyc systems.  No Intel system is
affected.

Document the spec update in the code comment introduced by the commit to
make it clear that the old spec language should not be followed by new
hardware implementations.

The functionality introduced by the commit might still be useful beyond
systems which adhere to the legacy behavior of sec 6.7.6:  Sec 3.2.1 does
allow Surprise Down errors on non-surprise-capable hotplug ports.  pciehp
binds to such ports and handles removal on Surprise Down.  It makes sense
for the DPC driver not to interfere with pciehp in such cases.

Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
Signed-off-by: Lukas Wunner <lukas@wunner.de>
Cc: stable@vger.kernel.org # v6.9+
---
 drivers/pci/pcie/dpc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811..5538dde 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -374,8 +374,10 @@ static irqreturn_t dpc_handler(int irq, void *context)
 	struct pci_dev *pdev = context;
 
 	/*
-	 * According to PCIe r6.0 sec 6.7.6, errors are an expected side effect
-	 * of async removal and should be ignored by software.
+	 * From PCIe r3.1 to r7.1, sec 6.7.6 allowed Surprise Down errors as
+	 * a side effect of async removal which should be ignored by software.
+	 * Newer revisions point to sec 3.2.1 instead, whereby Surprise Down
+	 * errors are blocked on hotplug ports capable of surprise removal.
 	 */
 	if (dpc_is_surprise_removal(pdev)) {
 		dpc_handle_surprise_removal(pdev);
-- 
2.53.0

