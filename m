Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015990;
	b=ulko0oBGljwK7NI1ChtwC+UiQcwXCDUaelA7fDOMmb5Hl8Aw6DMH4HQawHJYnUUqfDj5
	 W1xAxkB81NwWTab/h7bOwdfUAx0852LOF3svDUhyhMr7YTm3UgLKyYUxwqCzxJgJfu7Sm
	 f3opKZii6je5j1f42uIMy6u3vdr0ktVO2Pvra79EcL/eekVb6lL7qH2PyyLktE+sINYdN
	 LEkpddRyjAwKnX6ySBv1fceObVPxp0jKSbPP5HbfWWogeAWu/8fg8ddk/T3TaEILCB4Io
	 E2cAXXne8FGCjdA8LAOKeRw01/HZMyQL6j84BexnErLpxn/Y+I02PLUnL0WxakGWt9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LCY+wFmfHEiydo6wUlVZLRrtaKyCzJDwLoSwA7GyI6A=;
	b=q3JwRE9q7OainzKH16tRK/IWPfUNSm5yjS+eDEES7I03IKIt90QbWkj2YHwH92ciEYb8
	 1WmiKV9sjWjaX4PxnuBxCZMzWgdDJ62qWcpaT6Mrq316pUWxKmF4i7KWTFWUh3aNTjZ9Y
	 Qpjpuu5Bun8SiEq1//0QN9WCdufy0p6tXesDF8qNsdtFiVTBNkJIEVe3kNWq8Zo4qjXkf
	 eI7w+X5jVVOD03P85TSpeaWJrekVSw4R6TNsLWH1VzZy7nEMwVGTx5hyxZJ5XRCWNjFbz
	 UA51PymAiTHf5p10+3TBldzaVzybyyvCop832TpxB224Uo8DSIsjz1gBa7U+LEnExXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgU7dbkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FD3606A31A;
	Wed, 23 Dec 2026 08:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgU7dbkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06CB1F000D9;
	Wed, 23 Dec 2026 08:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015990;
	bh=LCY+wFmfHEiydo6wUlVZLRrtaKyCzJDwLoSwA7GyI6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgU7dbkJE52gjCVZCEv7iTWTSxhTN7vxmFwhO4u5atHRlwGFJZBPDqLrjINNPQ+UO
	 qoQwDBXhWQ4tJsdvSALD27niARqq2h12zYa8iFpFtXs/AIt9AMYzctKz28aqo2Npvn
	 omAap2sFMrIK58ZMBDalZfiV/rddmOVHddIR2Nf5VW4r8pU/WiGZLAYbSvOpFJ8Pw1
	 2vdR6czGZjprrS7rnmN7y3m/tTyMimt+8YrzACOF9UUJeMQotmRbsWUtidO4NmQoXu
	 wi9aCUGHmpxvZVlcyWlAMmGYjUMIl1axqhmEJBmOIR2WZ7KdxcXK+1cPY7Ui0lHwMF
	 Wr0Iu2+Hb5mCw==
Message-ID: <sashiko-outbox-285831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Deng" <wei.deng@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261223-b4-qcc2072-aux-v2-3-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
 <20261223-b4-qcc2072-aux-v2-3-477c63dbf9fc@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:53:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Bluetooth: btqca: QCA_QCC2072 missing in
  qca_disable_soc_logging() switch
--

commit f5870201ee08e8388423e45b2eac1627d11d7d43
Author: Wei Deng <wei.deng@oss.qualcomm.com>

Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2 auxiliary driver

This commit adds the "pwrseq_pcie_m2.qcc2072-bt" entry to
qca_bt_aux_id_table[] so the PCIe M.2 auxiliary driver binds to QCC2072
Bluetooth devices using qca_soc_data_qcc2072.

> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index c0361dc0d9607..24d166a4579c2 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -2986,6 +2986,10 @@ static const struct auxiliary_device_id qca_bt_aux=
_id_table[] =3D {
>  		.name =3D "pwrseq_pcie_m2.qca2066-bt",
>  		.driver_data =3D (kernel_ulong_t)&qca_soc_data_qca2066,
>  	},
> +	{
> +		.name =3D "pwrseq_pcie_m2.qcc2072-bt",
> +		.driver_data =3D (kernel_ulong_t)&qca_soc_data_qcc2072,
> +	},

[Severity: Medium]
Should QCA_QCC2072 also be added to the qca_disable_soc_logging() switch
in qca_uart_setup()?

With this binding, qca_setup() -> qca_uart_setup() runs with QCA_QCC2072,
but the switch in drivers/bluetooth/btqca.c omits it while including
QCA_QCA2066, QCA_WCN6855, and QCA_WCN7850.

Skipping qca_disable_soc_logging() leaves firmware diagnostic logging
enabled over UART after NVM download, causing unnecessary UART traffic
and host wakeups.

In drivers/bluetooth/btusb_qcom.c, btqcom_post_setup() sends the same
0xFC17 / 0x14 command via qbt_config_fw_logging() with fw_logging
defaulting to 0, confirming QCC2072 supports disabling it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-qcc2072=
-aux-v2-0-477c63dbf9fc@oss.qualcomm.com?part=3D3
