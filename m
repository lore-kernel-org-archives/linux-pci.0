Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394217;
	b=RNmLLz0Om+rwak3YqpOwdI3Vbu+S/xKzz4Zbzr4vrVnLY1XFkwThc7sYqYZmZSVizrAH
	 FC6k2uBQUQC7lHRGbWqXuyNrGt6AuZBNm6GXIqFvEom5l+wHUTzVKHTd3/ufWcPYID7DR
	 aY6Hw5PWRwW9l8AP8VVstnVdaRa14hxgcTuNyyJhdzXrepkTzcqte76lMZ3wofPiPtyqf
	 nXQ30G5DnyzlkAxbp4fIXP+4kZtsNA9iOIR5kThMcjD5bBuVZW/Qv8wDvVoCKQyKNSxOa
	 mZnHl7oRfXiQ7Hb4PtTQU1umBXWean8UqnqPbd7YtHJ3SfWYD4Jn4rRG5cY/2DmAjZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394217;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:From:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=1nCdOjvudje9adyIcCv50G+NzU4/9wiCg4JdlHx/B6w=;
	b=bBoVMa/D12DTtRSpBiiF3Fr7H/8pGfWkJQ9qH1TMVJB0TPjFqELAD6yl5euiXk6frJ3f
	 gWMzuYLEBQFdAFmFBebJ8WYbB4XtO62lgdGnyvlrRnmfckctadeIoyQjn+O1KA55TU71F
	 rXYA2me/8IklqMNALPGwxbMoEZaqGK5MKEmwuF7x34sQSdFYvelfpNvGmbD2S5omBTa7r
	 3syVeGVS1xpTjWAln43ovAM216AhOijL2Og7a+UxHNDyNaJWYCSgAdzc3duGF82Dobr1J
	 2Sn/d3UOmI80VNswMGdF0oV0kxMpQ6O6o40eafDAGh6UVuXSgQsj+B8qx4pUkwx+DtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Y6XOYa9l;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBC5606A336
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 14:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBC5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Y6XOYa9l
DKIM2-Signature:  i=1; m=1; t=1796394214;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:j1hutbM74cdpnhIcuPRGcxDljHpP
   1EwedZVY5IPuJABT8WblMmyIZKiC3xNI40Xibx3a60zrVjr5Al3dnFy2EZIfd4yzQyZaTvbb1C7
   Q49EfY/wAphi5L8AwWnFS54yPW1gkIay/RYWi7ynxcS4SLQDIECuDtbJ0tYhfOecktFhp92NenX
   tkrlfBXwai20VaoYNFxuDXgpXwIyxuArrFerLFtqssukVFkBpNNzYUVdb76UbGjZEl6blLL0WeL
   xpc7MhSx/4NYyKhxtdNuOqguI3WdxLoqzbSLG7k7BeZF/MDM2Zg83a9F562YPBACzT64x9XFmeu
   hX4qvl1U10IMbA==;
Message-Instance:  m=1;
 h=sha256:
   uYZBDYe6GMHsUKKig9tYn3xmRqAlsrd2fmnZEt89oqQ=:
   2MVPHdQvdPlkVxeDCMgtt2HReGiOYkcq/CF+28pBuEw=,
  sha512:
   v84W//KybIrjGaZpWMg5an0rsfq1d3Ct8CAh3duLy2Ei1geG2MJnHrg8QzGY4FIPfmyugYFosogOagUUxh0cNQ==:
   /bMivAyjX61cCu65qMN2qJ8BU9eIjU+V9pd3uEehTXgnRfBAPoBoqc4q2h2a0Mn+Sbd/1dJj4PKhPKZfEbjjkw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796394166; x=1796998966; i=markus.elfring@web.de;
	bh=1nCdOjvudje9adyIcCv50G+NzU4/9wiCg4JdlHx/B6w=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:From:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Y6XOYa9lgYq3fzWzNhI2nq9F49+HG2K4smAsU8cCrQy/OdezfZtfMHqJNkRId3QI
	 J4uX2m3E2CMm+LNv/nSTEiuyPRLUkABX/CH0JHCcimhqcpM3H1rFFJUrqDPhn8YzH
	 7aYq/z0WNFugYvZmY5wjwcDS11BclJI2oD1KDfrzCCP4kxiLP8n+QfbxNTDbUOWWO
	 rgWTzVGgwv5sOP+TvtjZFy8dMe04un+VzUGNs3oSkkE29Z8hqVNEc39EqYF33zcTE
	 A5d/SxOdKoZDJJymZlvUWAj/kLTYKmx2zweZ4IXngqgMBKYlL9k1V527s6wESC83f
	 Gdt+ZxdjvkayywP3Qw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MuVKK-1yPWo33rT0-014Oil; Fri, 04
 Dec 2026 15:22:46 +0100
Message-ID: <4d62f3cc-f1da-46ea-aab7-1c69770399b3@web.de>
Date: Fri, 4 Dec 2026 15:22:39 +0100
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
Subject: [PATCH v2] PCI: xilinx-nwl: Use devm_clk_get_enabled() in
 nwl_pcie_probe()
To: linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Bharat Kumar Gogada <bharat.kumar.gogada@xilinx.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@kernel.org>,
 Hyun Kwon <hyun.kwon@xilinx.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Michal Simek
 <michal.simek@amd.com>, Rob Herring <robh@kernel.org>,
 Sean Anderson <sean.anderson@linux.dev>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:qO8bRcliXFKbXmQeZrW5vcVVXiylH7KNJUoRg/6746q34qLKinF
 /FWUGaMPzQIIADC3062ywVLsTu7mxJRxkmwyB8n8wBqVb6GKYZmu/R8WKaIl8xTpyMr7gdc
 8lI2DaegapvA9DOyCP98PoMnutE0iOCRLPLZW9CnB5fydWBY2JrSgyg8gpCDV6luLPsAFlU
 wYdGS+kVzDPnS5P4ArQcg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:9imA9PTL0ic=;yMvrFOG3EEoxM/a/uS3k4+zFpPg
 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
 YOG1wHEaG+O3rcgDvI40dCLQ

From: Markus Elfring <elfring@users.sourceforge.net>
Date: Fri, 4 Dec 2026 15:00:34 +0100

Replace the combination of devm_clk_get() and clk_prepare_enable()
by a devm_clk_get_enabled() call.
Delete a clk_disable_unprepare() call on an error handling path
and in the implementation of the function =E2=80=9Cnwl_pcie_remove=E2=80=
=9D.
Drop the label =E2=80=9Cerr_clk=E2=80=9D.

This issue was detected by using the Coccinelle software.

Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>
=2D--

V2:
Frank Li and Manivannan Sadhasivam requested a different change descriptio=
n.


 drivers/pci/controller/pcie-xilinx-nwl.c | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/controller/pcie-xilinx-nwl.c b/drivers/pci/contro=
ller/pcie-xilinx-nwl.c
index 0dee19fa24ca..fd134317e9c4 100644
=2D-- a/drivers/pci/controller/pcie-xilinx-nwl.c
+++ b/drivers/pci/controller/pcie-xilinx-nwl.c
@@ -844,20 +844,14 @@ static int nwl_pcie_probe(struct platform_device *pd=
ev)
 		return err;
 	}
=20
-	pcie->clk =3D devm_clk_get(dev, NULL);
+	pcie->clk =3D devm_clk_get_enabled(dev, NULL);
 	if (IS_ERR(pcie->clk))
 		return PTR_ERR(pcie->clk);
=20
-	err =3D clk_prepare_enable(pcie->clk);
-	if (err) {
-		dev_err(dev, "can't enable PCIe ref clock\n");
-		return err;
-	}
-
 	err =3D nwl_pcie_phy_enable(pcie);
 	if (err) {
 		dev_err(dev, "could not enable PHYs\n");
-		goto err_clk;
+		return err;
 	}
=20
 	err =3D nwl_pcie_bridge_init(pcie);
@@ -889,8 +883,6 @@ static int nwl_pcie_probe(struct platform_device *pdev=
)
=20
 err_phy:
 	nwl_pcie_phy_disable(pcie);
-err_clk:
-	clk_disable_unprepare(pcie->clk);
 	return err;
 }
=20
@@ -899,7 +891,6 @@ static void nwl_pcie_remove(struct platform_device *pd=
ev)
 	struct nwl_pcie *pcie =3D platform_get_drvdata(pdev);
=20
 	nwl_pcie_phy_disable(pcie);
-	clk_disable_unprepare(pcie->clk);
 }
=20
 static struct platform_driver nwl_pcie_driver =3D {
=2D-=20
2.56.1

