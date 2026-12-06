Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596057;
	b=IC6gAO3uL06fcTKx/5nGhOJz3ziU5wN5/EZStpJxs5sE83vHpfgsqL8PTLv2qteSuWMQ
	 xLklcDGvLL8t/LP9uXTIUy47H34cIPg+NndNf5Jkc/b4Pony9yZ5/dXOksE4skR+1XW6w
	 H1Y0Yq6nvX+GocYIej8EOgdMk/zotnkg5MgcESiZc51QpLxyuprGInlaBoRinyj3z2Phu
	 CWOkEwlv1g1X7Cqc1IvQGeO06kbiDkDO7FRwaAhDrM/zwOsAqMC1OT1cq+1f4doA0wjgh
	 560MGOwVpBTfHgT/nQwwSvJ66Q+jzMlnRtklLfci8e0XhOhUn3zmILzNEUUTPw1/jtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=P7S0U1edkvCacofeEnlYgM0huWVlEbehBqmuQ+YIumo=;
	b=4KN/4LHfUoYwOLWzB8dEUe+FOw2gNsfRZ0vH0FE0vorLKUH8FPXsAu8IjHlbdBZzy63Z
	 FbvP7mT5wcickKazKUuJxPXccTNQAjoJVqgoqr/KARUeLqzyg0uG1VO/+4q1aTAoDWhEx
	 Y9GLw39P4zNDCWKMmd/TddHDVqao0apMhARAXQgaFPfboBQDETXa645S8OG9oyZ1LE4Pi
	 WnFvQdSxUtwtHK9D6z7gidpKPsmN2rLTQzkdg3POfssmsG1sCWP0pbvntOfDJANXvnVvk
	 nLQMXpsav7owmUjMQntuggh5oc36KIXlzYTl+Rq2YvESiLNcIHQoB10Vvo9EGQls8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJWZIlws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C191606A322;
	Sun,  6 Dec 2026 22:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJWZIlws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25EFE1F00A10;
	Sun,  6 Dec 2026 22:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596057;
	bh=P7S0U1edkvCacofeEnlYgM0huWVlEbehBqmuQ+YIumo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eJWZIlws3TqeLKfXdTf6pJJXONCswGoIptMUpBYOI+Ey18kIk31aCbTDoo+ny2LFD
	 8hKKDMHmR9gtvlcQPzBK9Jd4k8+xeTZlutJqogFIc0hRLhqyXVX1j/f3tJJrzrFpNj
	 vl2sdlVs4A7n+rDtCu8gwTRlyMcGB51NCEQfrPuI8lzyGZfbDjNofSv/9T5GMzO4/n
	 DBzPtYY4/xZ96pCWcd63HE3FJM7pK3LAejUddQYC2sBy7J7oQn2mOY7plOymPR8R2a
	 deMs0uFTmOjezJKFcIxOXw0KF34M7EudzgUBm41Bt/uflpeGkF7dnzbSBwgas4bfD3
	 Jt56mMA4yYp5A==
From: Niklas Cassel <cassel@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Koichiro Den <den@valinux.co.jp>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 5/5] arm64: dts: rockchip: Set refclk-mode in the ROCK 5B PCIe overlays
Date: Sun,  6 Dec 2026 23:26:12 +0100
Message-ID: <20261206222606.2922399-12-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206222606.2922399-7-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1506; i=cassel@kernel.org; h=from:subject; bh=p692mn8fg37wc1L48BGREnugnN0yUkTuJHcp4NC0zKU=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/xXXiqjaDt545zJK89cmndCaZPs+fWmi7bJXf517 mCksORJqY5SFgYxLgZZMUUW3x8u+4u73accV7xjAzOHlQlkCAMXpwBMpGgpI8OCPc6HV/wwaVEI 9tk13Z9tv4AFQ1tEpuL8+Zb+bDyzvC8w/C+eV3B1bom+g2jmj3WdCQnH3vryzLnQKyyQ9VJdTC/ KggEA
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

Both overlays configure the PCIe3_4L controller for SRNS, but only for
the PHY, using the vendor specific rockchip,rx-common-refclk-mode
property. Also describe the Link with the generic refclk-mode property,
so that e.g. the Slot Clock Configuration bit gets cleared.

Keep rockchip,rx-common-refclk-mode until the PHY driver can derive the
receiver mode from refclk-mode.

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso   | 1 +
 arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
index f229cb49da68..8e3df994a40c 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
+++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
@@ -20,6 +20,7 @@ &pcie3x4 {
 };
 
 &pcie3x4_ep {
+	refclk-mode = "srns";
 	vpcie3v3-supply = <&vcc3v3_pcie30>;
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
index 1a0f1af65c43..f2a82a323322 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
+++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
@@ -14,3 +14,7 @@
 &pcie30phy {
 	rockchip,rx-common-refclk-mode = <0 0 0 0>;
 };
+
+&pcie3x4 {
+	refclk-mode = "srns";
+};
-- 
2.56.1

