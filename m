Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140139;
	b=NV2KcNFtSYtQnFzLDVoZJMcEz/HSFQVshH/wGZU+9Jg4quFldOYYum5y2sK7DLQvd6zx
	 gFC4wEl46N633fpuaw1hwxtJG9a/O+1O44yMDKqKDpPhdB9dfQRFjqk7kSFg6IMxwpSPR
	 Iby7CnsGkBMdy4o4Qzbi4GHiOBk78YoLN3PljavkyIBBX15M0ENdCsBHX2fuxIKUtJtS0
	 jZ+oNvQ0L79ECexl6h48v6a3ARfUNQyIugDhW60q5L5RkAPT8faoNvcqFTm6ctUq73Yt5
	 Ni7D45muvi80ceDNIAjhM/DWlFUo7zKePsRHdtkDeZCcO08hOXiiqo5q82/C4pHzK8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
	b=W2o7jJnLzpuknFRl6PKur/WSq4W+m2ouM06Ri+Og/BChMiDdkloabgt1+JlCS7yv529M
	 cecd/RhdQ4bdmzq+qldRr6fhqSGFebiS0mEDQSgerVSnUlTTj2ROI3VFhQdtA3DlwCGGB
	 iQJG9DIc9LyhjDPAHJDimh/p1fj282CvBMdeLkxPrNyG8PTlaj0wdvuPI7JpEbkfAo5kf
	 zZ/babEyJFW2SExQQO+spk4wxjGw5dcwQnv6HScxaZgj0U8rz5LBE/A0yIhuR7PNvoJVN
	 7uGzbBOutfohMXCtjxUTDsNUmoFJsMhL4QIGiv31xWrCcKQxQBpTLWwaQZswOVjA7wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9qHKZZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E93606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 15:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9qHKZZH
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so13199335a12.2
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 07:48:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140137; cv=none;
        d=google.com; s=arc-20260327;
        b=J2WOLI/tYG21adVx2yDu1h2fC2ah3fx3spkhgxGXMa+a6cz1b6WPc5GSZjze84eDpA
         ak+dsWho9dopJXfMdVWIXppmakZc8xZl5vTfNX3vkATSweBQZ0LLBZ9kMgMMOYS6wC1v
         dkXZGCnZlj3iTdfN3hfLwMdRyQKun3lrWpRYPBBdUmHGry67jxamvumQ2FgX4q/6iL4F
         P7kPyxgYMDhdBt7Vlp7QmUj1KmhkNtex3tXiN41ECcGhRLinHpkqexaziokxb0m1ejQe
         ACRRocqSIuIDI0eqTrQ7iG5gG6AMl37Us+gHZuQjW/6gzivC2q1lEH5PcELjtOBUIa+H
         bXuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        fh=DcfDVLrjOHiNI4cxPKTkO2hdMGvRGinGSVTs2ADFTLI=;
        b=iQV8IPXbExujyHL0At/L66tw1MtT9edtDQvI2S7sl0nujrgOtJha6yc5feXcAQDEDg
         pjGmtuILWJtKpEOb5moMI5bXzrriWtseQdL6Kl7nBuRqRqY3jd3zJKJPvR+Q13lAFDLN
         cUkihsmLSc2yFmdagcZbhSm6CZDu1HH0WmcOlYp7uzaY6CZ07oSThKernlwr9uuT+WIk
         vbMJoBZw5F9VgUAUTXG+6h9x8q4HqCQj3MIc7wr2H1E6MoRDBv7oIdIl7Tz5CWEFLlJE
         UmiI7fVlcRZgcCNA5LSU1HvLBlnGQ+THKO03kKLnXvJ/txxcBztbJSeV5lV/7kn/paye
         gF/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140137; x=1796744937; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        b=b9qHKZZH9AKIqaePOXLXkRXQ/2XqBa+w4vi7Ye8eZa9tVs0iLtMLO4moiTnvgr7y6g
         8F4kcg18WKrwdvCDDYfNErQu4Q7YtukGqCgomrRIC7Iqr+475nVk59+q3HYH86FidS6Z
         eI8rTqJETMXvc5JmiVLbtExHnnwtUTG05G3nzJWoCtOIciqmDpW/EBwArvDrT6nrrGkW
         M5n9EXjyLT3/3P25zqDE5ujaxjeQkoxXb6ONCDSz/8zmyy3UrqSChm+Dd1256Gqigt/e
         cMZJSdGOrRHCV1NgicG6nVXgU0iQn9LRXpHGldlFFtmd/jp0jPxRvCIGaSAhpEiC0AMA
         0eNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140137; x=1796744937;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        b=R2gpVi543GjSfFqxuxKzND62MNVknnhACdmplYumtujNyQMRDGHV4mKTgLesyRfnx6
         IWm7//msfoZ0Z4Fl6CeHMECmalIev2PkjyXU2SwwEo729xkRiLmb6CJHQOBscWaZ7IhX
         +QlNd1HVwZCp+ssASnCnWVAymmfwC0bFgdFSwblDeg1+4YNLvZ2QdZT+Ot6IA1IEM2QR
         fRQwiqoC942zg3PQnckObUyOHdLA6rynisFCxDP69zBlUFYDLZCsAZTqqT28+i8I4Xnr
         IvA6QtSTK/zRgejezsZ/O8LsjMMMEpInC3vYYHMSv2DyHEbDRtTbWUakXR+G4SM4lE6O
         i22A==
X-Forwarded-Encrypted: i=1; AL+hErEN6WDozoOcc34YOsIvPh1GjNqVjFxXVVGYNhtc/gCPxvKM9YpnzVaYs3Bpkxrl+P6kvF11SAfHH80=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Av/SrqroaN/NYyGArmOtGb7+DYfIh5KuLRRa3SeOczVaDhGwH
	eoct+JzzYCq/0BjMrGWYVygq1S1s1NyuCvipt70ACl7HLEwbz6J9zrA0nWvghNQ1m69Ma4iI3wI
	88a0BTTH70YDFWla5kj4pJN9w/7XmoaQ=
X-Gm-Gg: AZFdTZcd8vJNvA7DQAuO4+kUfm3HvbLvNcmCSj7RKkIKUqkdv4xAw+z0RO+pQJBwNM2
	gKlTUaU4IohiHp3jbwxSBbxbPBiKP5XJ+AQdNrTG3qCYhKUJmYmzS0cBhKRHWYJrGDqG9A7AXdu
	iUsg/k5ZhCo8vprlkTFjCBXpQxm6W3RyxeTiP51I67Oy2vqsJihkdp/XOvF/Ryus6chjyrZ8WP3
	nJiPlhl5u3iXNbk6HmHkFEnRh+ov9mD1xaxiQhjI3UjfQ5gqAr1QfYKMo5RLmOfvL4hbkVXbY+O
	kOYPD8rSbxLCFs8yBUpd50sXbjVOajlUoWdDd4sL6+B9xXV+TRYyU/cswqAj6jXIGu0/m+xEeGh
	tSY8K9YgOIGLB+ij8V6ZYF6UhA2Ky4LEB830V7JhU/CC8AE2ZV3DcuLLj
X-Received: by 2002:aa7:db4b:0:b0:6b3:c089:5806 with SMTP id
 4fb4d7f45d1cf-6ba37c7bea7mr18823509a12.4.1796140137370; Tue, 01 Dec 2026
 07:48:57 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv>
 <CANAwSgRaHubdh8o5Zd3k5Sa_jf5fWuEuCXqbQu7gGL71MwC+8g@mail.gmail.com>
 <20261119-re-anand-rockchip-hib-rails@iav.lv> <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com>
In-Reply-To: <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com>
From: Anand Moon <linux.amoon@gmail.com>
Date: Tue, 1 Dec 2026 21:18:39 +0530
X-Gm-Features: Aa3M54r5Fj_kTFXof30h4-4Olweua9OHWb47UKVSSb3Cx0_If3yCoWgWm9WOlzg
Message-ID: <CANAwSgQ71TH6Y5oxsT4ztbFsZeUZ9Rt3PKSHNjcttwWdEnmCTw@mail.gmail.com>
Subject: Re: [PATCH] PCI: rockchip-host: Support hibernation with endpoints in D0
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Igor.

On Thu, 19 Nov 2026 at 13:33, Anand Moon <linux.amoon@gmail.com> wrote:
>
> Hi Igor,
>
> On Thu, 19 Nov 2026 at 11:54, Igor Velkov <iav@iav.lv> wrote:
> >
> > On Thu, 19 Nov 2026, Anand Moon wrote:
> > > It looks like we aren't disabling all the PCIe regulators (0.9V, 1.8V,
> > > 3.3V, and 12V)
> > > during suspend and re-enabling them during resume.
> > > Shouldn't we power down all of them on suspend and bring them back up on resume?
> >
> > This patch keeps the rails as they are: suspend_noirq() already turns
> > off only vpcie0v9, and the other rails stay on from probe to remove.
> > The 3.3 V and 12 V rails power the endpoint; cutting them in suspend
> > loses the state that the PCI core and the endpoint driver expect to
> > keep in D3hot. Doing that would be a separate change.
> >
> Makes sense. Thanks
> I will check the disable and enable regulators to help with this issue
> and will update you.
> > --
Since we tear down the clocks and PHY on suspend, we should also assert PERST#
before cutting endpoint power and clocks, and disable all PCIe
regulators to keep
their enable reference counts balanced across suspend/resume.

Could you give this patch a try? My RK3399 dev board is currently broken,
so I can't test it myself.

$ git diff drivers/pci/controller/pcie-rockchip-host.c
diff --git a/drivers/pci/controller/pcie-rockchip-host.c
b/drivers/pci/controller/pcie-rockchip-host.c
index 5b071bdc4f90..ef5626c145d6 100644
--- a/drivers/pci/controller/pcie-rockchip-host.c
+++ b/drivers/pci/controller/pcie-rockchip-host.c
@@ -841,6 +841,16 @@ static int rockchip_pcie_wait_l2(struct
rockchip_pcie *rockchip)
        return 0;
 }

+static void rockchip_pcie_put_vpcie(struct rockchip_pcie *rockchip)
+{
+       regulator_disable(rockchip->vpcie0v9);
+       regulator_disable(rockchip->vpcie1v8);
+       if (!IS_ERR(rockchip->vpcie3v3))
+               regulator_disable(rockchip->vpcie3v3);
+       if (!IS_ERR(rockchip->vpcie12v))
+               regulator_disable(rockchip->vpcie12v);
+}
+
 static int rockchip_pcie_suspend_noirq(struct device *dev)
 {
        struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
@@ -857,13 +867,17 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
                return ret;
        }

+       /* Assert PERST# before cutting endpoint power and clocks */
+       gpiod_set_value_cansleep(rockchip->ep_gpio, 0);
+
        rockchip_pcie_deinit_phys(rockchip);

        rockchip_pcie_disable_clocks(rockchip);

-       regulator_disable(rockchip->vpcie0v9);
+       /* Disable ALL PCIe regulators (0.9V, 1.8V, 3.3V, 12V) */
+       rockchip_pcie_put_vpcie(rockchip);

-       return ret;
+       return 0;
 }

 static int rockchip_pcie_resume_noirq(struct device *dev)
@@ -871,16 +885,18 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
        struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
        int err;

-       err = regulator_enable(rockchip->vpcie0v9);
+       /* Re-enable ALL PCIe regulators first (12V -> 3.3V -> 1.8V -> 0.9V) */
+       err = rockchip_pcie_set_vpcie(rockchip);
        if (err) {
-               dev_err(dev, "fail to enable vpcie0v9 regulator\n");
+               dev_err(dev, "failed to set vpcie regulator\n");
                return err;
        }

        err = rockchip_pcie_enable_clocks(rockchip);
        if (err)
-               goto err_disable_0v9;
+               goto err_disable_vpcie;

+       /* Re-initialize PHY, release PERST#, and train PCIe link */
        err = rockchip_pcie_host_init_port(rockchip);
        if (err)
                goto err_pcie_resume;
@@ -899,8 +915,8 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
        rockchip_pcie_deinit_phys(rockchip);
 err_pcie_resume:
        rockchip_pcie_disable_clocks(rockchip);
-err_disable_0v9:
-       regulator_disable(rockchip->vpcie0v9);
+err_disable_vpcie:
+       rockchip_pcie_put_vpcie(rockchip);
        return err;
 }

> > Igor Velkov <iav@iav.lv>
>
> Thanks
> -Anand

Thanks
-Anand-
