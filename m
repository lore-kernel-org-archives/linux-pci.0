Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900051;
	b=sdjCqnV7CCN4gFbwH7LGezwx5TqHP33ydkC8Hx4B6ViMx/qp0ufA9uopHna+mILX99p/
	 0ORxPRjiNFjei1gFdSh8eii43guUvhgI4B5vI5mjquWg1hAtkxUYgRufIELpCu8VIlV7T
	 2S/3x0+lzXyr40ZvGI1i8BkTzcolLqhu1FKSWtz1sQ4HDVHR61rD/exz394pmffNnqvPh
	 BkVCgqYFxHMdILNMk/CRqFsaktvvyCXPlD5Mi3DBjI/nH8/oghgyY0e9YJUuEsQxEui5Z
	 kDvbbEQvQf4FdnMDDtIwHEpjlcyXXMCEIYNwXNeBa/Nv3APBpTzqwkMU7DVsTpz2tVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900051;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=vbm/4URHi/sv4RMCpLg8ZBjRMD/QpfhuMtyme0Qn8ys=;
	b=SikQq6r8Xy4EhrcGFnuKE7WZM7hrzDD2YaJYekK5zELazx8WY4K4uDqrF2rzzWdCy9tq
	 MZ+ZQktUHDKM3qVd1WlmYVLbVc1Nx9il1vIeB86da+VlTc3h6TwEQAH6RtqUz4ZUEnqIQ
	 tdheRSN5AD26yqZhV8svVhrGCwhFGiHq8y/z0AZHIH3AWd0WNZTYQNLKTyg50sAZXJaP7
	 f1j5fVfBxAs4x5cmQkI+AeHTZykJfh1aB12CAcIS2jq1Immk5KFH7r/YBzf0INSGXb9Sp
	 4UGUUq1y8lApBGETfjhPFg0LgTS+26f5wyLxhtN7x3woNp/syWvM69cbFVDnvDapNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="F2RQ/7jj";
	arc=none smtp.remote-ip=103.209.128.252
Received: from mail-m128252.netease.com (mail-m128252.netease.com [103.209.128.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D167606A31A;
	Tue, 22 Dec 2026 00:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D167606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=F2RQ/7jj
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71bfa2665;
	Tue, 22 Dec 2026 08:40:38 +0800 (GMT+08:00)
Message-ID: <c34af693-a5ed-4ebe-8291-da33b00db59a@rock-chips.com>
Date: Tue, 22 Dec 2026 08:40:35 +0800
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
Cc: shawn.lin@rock-chips.com, linux-pci@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Lucas Tanure <tanure@linux.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 linux-rockchip@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Heiko Stuebner <heiko@sntech.de>, Hanjie Lin <hanjie.lin@amlogic.com>
References: <20261221-b4-pci-meson-n-fts-v2-1-55d95465c3c9@iav.lv>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261221-b4-pci-meson-n-fts-v2-1-55d95465c3c9@iav.lv>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29b31723e03a4kunmd987071a2f72fb
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQkNIVhgdTRgeThpDSk8fHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=F2RQ/7jj16xtww6MZhAeaZPcLEGy6aqP4VU5vPOUytCX2OhNrtpHcWOmUnKHaDJwI0Ci8/OmmcZHmRAb8CvDzo9PO1opwrVlgqw3r174tdp/cMWBSVgP4B5YWojzJ/4fJ/kIsZMrhE/H6COjwTI00JQLUPXp4Wfz7oB2HC9fV3k=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=vbm/4URHi/sv4RMCpLg8ZBjRMD/QpfhuMtyme0Qn8ys=;
	h=date:mime-version:subject:message-id:from;

Hi Igor

在 2026/12/22 星期二 3:42, Igor Velkov via B4 Relay 写道:
> From: Igor Velkov <iav@iav.lv>
> 
> The driver leaves N_FTS, the number of Fast Training Sequences the Root
> Port needs to get out of L0s, at the hardware default of 44.  On
> ODROID-HC4 (SM1, ASM1061 SATA behind the port, 5 GT/s x1) the link then
> drops when ASPM L0s and L1 are both on: rebinding ahci, which resets the
> SATA ports, loses the ASM1061 after 2 to 17 rounds, and it stays lost
> until PERST#.
> Since v6.18 the ASPM core turns both states on by default on devicetree
> platforms if both ends of the link support them.
> 
> More FTS make the loss rarer: it came in rounds 6 and 11 with 128, in
> round 101 with 192, and not at all in 1700 rounds with 255.  Set 255, the
> maximum, as pcie-dw-rockchip does.
> 
> 255 FTS take 4.08 us at 2.5 GT/s, but the Root Port advertises an L0s
> exit latency of 512 ns to 1 us.  Advertise more than 4 us, so that the
> ASPM core leaves L0s towards the Root Port off for any endpoint that sets
> a limit.  The ASM1061 accepts at most 1 us; ODROID-HC4 now runs with L1
> only.
> 
> Keep both values in match data, so that a controller that needs other
> ones can have them.
> 
> Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
> Cc: stable@vger.kernel.org # 6.18.x
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> This is the N_FTS change that the cover letter of the meson PCIe suspend
> series v3 mentions; it does not depend on that series.
> 
> The 1700 rounds with 255 were run with L0s on and the old latency.  With
> v2, L0s stays off on ODROID-HC4: 200 rebinds, then 3 s2idle, 5
> suspend-to-RAM and 3 hibernation cycles (on top of the suspend series),
> no loss and no error in AER.
> 
> On SM1 the common clock N_FTS field of PORT_AFAC (bits 23:16) still
> reads 44 after the write; the other two N_FTS fields read 255.
> 
> The 6.18 backport needs dw_pcie_find_capability() instead of
> dw_pcie_get_pcie_cap(); I will send it.
> 
> With L0s on, the Root Port logged a Replay Timer Timeout in every round I
> checked, with N_FTS 44, 128, 192 and 255, and with 255 mostly a replay
> number rollover too; with L1 alone there was none.  I do not know which
> end of the link is at fault.
> 
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this patch.
> 
> Yue, which N_FTS does Amlogic recommend for this controller?
> ---
> Changes in v2:
> - Keep N_FTS and the L0s exit latency in match data (Krishna)
> - Advertise an L0s exit latency of more than 4 us instead of 2 us to
>    4 us: 255 FTS take 4.08 us at 2.5 GT/s (Sashiko)
> - Link to v1: https://lore.kernel.org/r/20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv
> ---
>   drivers/pci/controller/dwc/pci-meson.c | 38 ++++++++++++++++++++++++++++++++++
>   1 file changed, 38 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index fcfdd032d925..a1c2ffcb7db3 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -9,6 +9,7 @@
>   #include <linux/clk.h>
>   #include <linux/delay.h>
>   #include <linux/gpio/consumer.h>
> +#include <linux/of.h>
>   #include <linux/pci.h>
>   #include <linux/platform_device.h>
>   #include <linux/reset.h>
> @@ -59,6 +60,11 @@ struct meson_pcie_rc_reset {
>   	struct reset_control *apb;
>   };
>   
> +struct meson_pcie_of_data {
> +	u8 n_fts;		/* N_FTS for Gen1 and Gen2 */
> +	u8 l0s_exit_latency;	/* PCI_EXP_LNKCAP_L0SEL value that covers n_fts */
> +};
> +
>   struct meson_pcie {
>   	struct dw_pcie pci;
>   	void __iomem *cfg_base;
> @@ -66,6 +72,7 @@ struct meson_pcie {
>   	struct meson_pcie_rc_reset mrst;
>   	struct gpio_desc *reset_gpio;
>   	struct phy *phy;
> +	const struct meson_pcie_of_data *data;
>   };
>   
>   static struct reset_control *meson_pcie_get_reset(struct meson_pcie *mp,
> @@ -287,6 +294,21 @@ static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
>   	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
>   }
>   
> +static void meson_set_l0s_exit_latency(struct meson_pcie *mp)
> +{
> +	struct dw_pcie *pci = &mp->pci;
> +	u8 offset = dw_pcie_get_pcie_cap(pci);
> +	u32 val;
> +
> +	dw_pcie_dbi_ro_wr_en(pci);
> +
> +	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
> +	FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, mp->data->l0s_exit_latency);
> +	dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
> +
> +	dw_pcie_dbi_ro_wr_dis(pci);
> +}
> +

Given that N_FTS is configured in the DWC core, which benefits all
variant drivers, could you move l0s_exit_latency there in
dw_pcie_setup() as well, for potential reuse in the future?

>   static int meson_pcie_start_link(struct dw_pcie *pci)
>   {
>   	struct meson_pcie *mp = to_meson_pcie(pci);
> @@ -346,6 +368,7 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
>   	pp->bridge->ops = &meson_pci_ops;
>   
>   	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
> +	meson_set_l0s_exit_latency(mp);
>   
>   	return 0;
>   }
> @@ -370,9 +393,15 @@ static int meson_pcie_probe(struct platform_device *pdev)
>   	if (!mp)
>   		return -ENOMEM;
>   
> +	mp->data = of_device_get_match_data(dev);
> +	if (!mp->data)
> +		return -EINVAL;
> +
>   	pci = &mp->pci;
>   	pci->dev = dev;
>   	pci->ops = &dw_pcie_ops;
> +	pci->n_fts[0] = mp->data->n_fts; /* Gen1 */
> +	pci->n_fts[1] = mp->data->n_fts; /* Gen2 */
>   	pci->pp.ops = &meson_pcie_host_ops;
>   	pci->num_lanes = 1;
>   
> @@ -441,12 +470,21 @@ static void meson_pcie_remove(struct platform_device *pdev)
>   	meson_pcie_power_off(mp);
>   }
>   
> +/* With the default N_FTS of 44 the link can drop with L0s and L1 on */
> +static const struct meson_pcie_of_data meson_pcie_data = {
> +	.n_fts = 255,
> +	/* More than 4 us: 255 FTS take 4.08 us at 2.5 GT/s */
> +	.l0s_exit_latency = 0x7,
> +};
> +
>   static const struct of_device_id meson_pcie_of_match[] = {
>   	{
>   		.compatible = "amlogic,axg-pcie",
> +		.data = &meson_pcie_data,
>   	},
>   	{
>   		.compatible = "amlogic,g12a-pcie",
> +		.data = &meson_pcie_data,
>   	},
>   	{},
>   };
> 
> ---
> base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
> change-id: 20261219-b4-pci-meson-n-fts-b9ea367e8569
> 
> Best regards,

