Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516067;
	b=mWzdSdB6rbttEiwGM3LMNXydlo9AFbA5H1ZX1F0TgvmDUvGXOBPcMpeqiHqtQvUTYOrl
	 zOLDIyheOwvSNrH/1WV/fMD4hiFt0cqEUJAH+xl5Fhu2HiLl8TTM73RPC4P3sVnozPEG8
	 pTlz+fcW39rLXGS8RfzLL3imwxmfCi+e5zywyG1GFK5In74z1a4fk/i7wyDNSmC7RxZje
	 TE9IkxscchJ2mKQmnoOKJDoVAujjLkCAnfpe4nZ//OmBGyBnG02yEgfxDBshApI/XOott
	 /vZJ9PDDWCWUP7Wl1xv2jWRcvSZj2fZboU9BFSm9KCHApwJ19qw54oszhWHy/G9YW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516067;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4Qi2/00yTlcnVo+4wlImKa3uP462takW6DJC6XmRZ90=;
	b=LLLXPTpWcQge6VF9xaEIcgfmDVHUveQD8QXAQjanO/TRh9hubyd4YHhUH2piFrlY531S
	 POH1Xks19hSWeIhCwu7ZTtKocKxGQPlSsyhQRd9PDeYVs+mZpze2yUgEOp7nj1OKPqThl
	 21i2HaErp58am/VrPQ70ZRPSkZaJGLXwwutGFT5Cafkiyw6xJ0BuRtxJkQBR6z7Gg/PLZ
	 xUl8286owA6ZCeJZDgfdYMAoWUUzLyEJ9l/kuxtd+ojIToYJH2oHXKi7OsWYU8wVLyncV
	 7ZpeA+eqYvkuDJEaj+M9nHYDV8kBTil/Ww2DvXbYK2V33fA169X41NJ9vzgtdH8mgTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57587606A68D;
	Thu, 17 Dec 2026 14:01:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 398521F00936;
	Thu, 17 Dec 2026 14:01:01 +0000 (UTC)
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
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints
 in D0
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Brian Norris <briannorris@chromium.org>, 
 Anand Moon <linux.amoon@gmail.com>, linux-pci@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
Date: Thu, 17 Dec 2026 19:30:58 +0530
Message-Id: <179751605840.62896.434814466559273117.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5938;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=dEx4xBdsSpuhtRTKHX1XYBuX+jZIE6+Fwc6AScy2rc0=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI+sdt1yhj4W4TlrT/j6mMBzp68cJGMum7zbJu
 rv2hBRhUmaJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayPrHQAKCRBVnxHm/pHO
 9ZyBCACA+SG9hEjqzWmbIWgEastfzBp3jEFmVQyCqhiswQ8P+iKyn+/vJZ+LhJPiXVKFTr5mIBy
 b8O5tWAC5xIJY+9r6cBWe9MDfcPNqKsencBSEooRBU2NRJKmWx4j56q1Qlc18SeL69Gn/3xB6hT
 2Y+j+ouU05jkIzAv1Y6lZGkGzlaPKjCW9xZQZthNRx6znXje95qsA5IQvWqlkAAH5cPsLkDL2wb
 1HI5U/6WKHKU1KRWjmtxk0SMp0GqKo53cKrvONFx0702rnf9Y7AuFFfgO4msVWDRcWqaE5bpC+k
 SCAHu1ChnThJnUUPLf/sM9wBR/dYwkOFnoxjkWbE5vnK/rj+
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-11 03:51 +0000, Igor Velkov wrote:
> The driver runs its suspend callback on every system sleep transition,
> including hibernation freeze and the quiesce step of the kernel that
> loads the image. The PCI core leaves the endpoints in D0 there, the
> link does not enter L2 after PME_Turn_Off, and hibernation aborts:
> 
>   rockchip-pcie f8000000.pcie: PCIe link enter L2 timeout!
>   rockchip-pcie f8000000.pcie: PM: failed to freeze noirq: error -110
> 
> Outside firmware suspend, broadcast PME_Turn_Off and power the port
> down only if pci_host_common_d3cold_possible() allows D3cold for the
> hierarchy, and skip resume if the port stayed up. This also keeps the
> port up across suspend-to-idle with an endpoint in D0. Firmware suspend
> powers the port down as before, because the firmware may cut its power.
> On restore, power the port down and bring it up as on resume, because
> the kernel that loaded the image may have left it in any state.
> 
> Fixes: 013dd3d5e183 ("PCI: rockchip: Add system PM support")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested on pci/next of 7 Dec with this patch, before the firmware suspend
> check was added (it is false on these paths), ROCK Pi 4A with a WD SN770
> NVMe: 5 of 5 hibernation cycles restored; s2idle 10 of 10 with ASPM
> disabled (NVMe in D3hot, port powered down) and 5 of 5 with ASPM L1
> (NVMe left in D0, port left up), the NVMe readable after each. Deep
> sleep does not resume on this board, so the firmware suspend path is
> untested.
> ---
> Changes in v2:
> - Broadcast PME_Turn_Off only if pci_host_common_d3cold_possible()
>   allows D3cold, instead of dropping the freeze and thaw callbacks (Mani)
> - Keep powering the port down on firmware suspend
> - Keep the callbacks listed one by one, now with freeze and thaw:
>   NOIRQ_SYSTEM_SLEEP_PM_OPS() followed by .restore_noirq trips
>   -Woverride-init with W=1
> - Drop the comment above the pm_ops (Mani)
> - Say "Fix" in the subject, add the Fixes tag (Mani)
> - Rebase onto pci/next 403f34154288
> - Link to v1: https://lore.kernel.org/r/20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv
> ---
>  drivers/pci/controller/Kconfig              |  1 +
>  drivers/pci/controller/pcie-rockchip-host.c | 42 +++++++++++++++++++++++++++--
>  drivers/pci/controller/pcie-rockchip.h      |  1 +
>  3 files changed, 42 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/controller/Kconfig b/drivers/pci/controller/Kconfig
> index d246bbe37948..5685b501358c 100644
> --- a/drivers/pci/controller/Kconfig
> +++ b/drivers/pci/controller/Kconfig
> @@ -310,6 +310,7 @@ config PCIE_ROCKCHIP_HOST
>  	depends on OF
>  	depends on PCI_MSI
>  	select MFD_SYSCON
> +	select PCI_HOST_COMMON
>  	select PCIE_ROCKCHIP
>  	help
>  	  Say Y here if you want internal PCI support on Rockchip SoC.
> diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/controller/pcie-rockchip-host.c
> index 1e1556e436b8..285429225efd 100644
> --- a/drivers/pci/controller/pcie-rockchip-host.c
> +++ b/drivers/pci/controller/pcie-rockchip-host.c
> @@ -25,8 +25,10 @@
>  #include <linux/phy/phy.h>
>  #include <linux/platform_device.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/suspend.h>
>  
>  #include "../pci.h"
> +#include "pci-host-common.h"
>  #include "pcie-rockchip.h"
>  
>  static void rockchip_pcie_enable_bw_int(struct rockchip_pcie *rockchip)
> @@ -844,8 +846,15 @@ static int rockchip_pcie_wait_l2(struct rockchip_pcie *rockchip)
>  static int rockchip_pcie_suspend_noirq(struct device *dev)
>  {
>  	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
> +	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(rockchip);
> +	bool pme_capable;
>  	int ret;
>  
> +	/* Keep the link up unless firmware suspend or D3cold may cut power */
> +	if (!pm_suspend_via_firmware() &&
> +	    !pci_host_common_d3cold_possible(bridge, &pme_capable))
> +		return 0;
> +

Still, if the link fails to enter L2 state during s2mem or D3Cold allowed state,
the driver should continue the power down procedure with a warning. Refer,
dw_pcie_suspend_noirq().

And you are not handling wakeup from D3Cold. Which is fine, but you need to
mention in explicitly in commit message and with a TODO comment.

>  	/* disable core and cli int since we don't need to ack PME_ACK */
>  	rockchip_pcie_write(rockchip, (PCIE_CLIENT_INT_CLI << 16) |
>  			    PCIE_CLIENT_INT_CLI, PCIE_CLIENT_INT_MASK);
> @@ -863,6 +872,8 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
>  
>  	regulator_disable(rockchip->vpcie0v9);
>  
> +	rockchip->powered_down = true;
> +
>  	return ret;
>  }
>  
> @@ -871,6 +882,9 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
>  	int err;
>  
> +	if (!rockchip->powered_down)
> +		return 0;
> +
>  	err = regulator_enable(rockchip->vpcie0v9);
>  	if (err) {
>  		dev_err(dev, "fail to enable vpcie0v9 regulator\n");
> @@ -893,6 +907,8 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	rockchip_pcie_update_txcredit_mui(rockchip);
>  	rockchip_pcie_enable_interrupts(rockchip);
>  
> +	rockchip->powered_down = false;
> +
>  	return 0;
>  
>  err_err_deinit_port:
> @@ -904,6 +920,24 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	return err;
>  }
>  
> +static int rockchip_pcie_restore_noirq(struct device *dev)
> +{
> +	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
> +
> +	/*
> +	 * The boot kernel may have left the port in any state. Drop the PHY,
> +	 * clock and 0.9 V references held in the image so resume starts afresh.
> +	 */
> +	if (!rockchip->powered_down) {
> +		rockchip_pcie_deinit_phys(rockchip);

Don't you need to mask IRQs here? PCIE_CLIENT_INT_MASK/PCIE_CORE_INT_MASK?

- Mani


