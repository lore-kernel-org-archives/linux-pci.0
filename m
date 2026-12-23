Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016031;
	b=AeCteqCU7GgjHfRuXeRKwOMoTKZJi2GT7LILh9amlT+vPwpgTp18EZ2/HFEMMDEb09+K
	 mdPVJUTp0s4uo6xiIo+aZWMKFPQ980i47wQr0CB9C02Uoi2Cv6ZAjg4ayP8bnle+MLUHJ
	 d2mRAyZTGWuuN3EyuwT9iViafykxJWehVxIkngABWbTCl0qkDSUi40Fvzw+kJsRRLla7T
	 UWejzotgXrGgFCWgK1sgkAhetUjIv0kOghHC+mdHagaQHma/mrc2yG95hjfyJXhqAlK+B
	 EbbHmwAFH62b8d3xVFz6YLIPnvlTA4RRPpt/m5uPMWlTl6fV19Q9zNYU6LWd/aGoAKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T0EoNQQ8QrwL450Q0eAecBlFC/DG6qkV9CeVCIMeSME=;
	b=tJzAjYQODP5M0mzsJpoZ/Dmfk3cp3RXZ5vmO8sASekRFtUyLiiP48zCpzptzcjFmazT6
	 2gXAkWGfFTs29vIb5Zl3q3EYdY9ZY1ZM3EmhqZZzLM564eaFqEXqDcBAgSs7ni4xdk2Vn
	 yMLyRKzbGqL4/XGgOqM3zByJFUxeKbJwjx6pjQtLGCcJnRX8sO9deZ1PX1a4i2dc0rYJV
	 3gWorFM6FjYVIxH6sYct45HxSWwVohsIU5yvc2AjWACLmujfmiE77OAxsiJaHTipkt/Cq
	 CIwTdo0rhcao+nRL5BX9kyw4IVWS2i2KznOyX+lFPA71ZKS6IBLld543KDU2bR+Jvzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDgXgXSI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4980A606A31A;
	Wed, 23 Dec 2026 08:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDgXgXSI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AED0F1F000D9;
	Wed, 23 Dec 2026 08:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016030;
	bh=T0EoNQQ8QrwL450Q0eAecBlFC/DG6qkV9CeVCIMeSME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JDgXgXSIB1bDb6S8URVzopIz6uTjl34heu/5bClyRK+6IfiuddRUe6ofYj609bEe7
	 nT+DHQxxW4MVICmJo9vCRdGJdMGaBpPvJ96cQoEuqjKvL/pb7RLdw7RmbNW9r7d64G
	 1CHbpuJSh3rpK/DMHLw6wv1BGGuoBozC+oQ6cwKekOQFmllwX2HTSRJiQxtQWrylB3
	 hCkxQOAR+/afL1PQiPYzM7YEe1Z3GIKApytcnm6rCsq+Y6BtnapkiNbvkoGDPjID1T
	 wFG8FFc+jbXx03PfLOIISHzJcnC45vTXRrqTVT6CzlHbiZQ7t9G27mSIzZFYil5/DL
	 SSDJzYgAMe+9w==
Message-ID: <sashiko-outbox-285832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] Bluetooth: qca: add QCC2072 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Deng" <wei.deng@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261223-b4-qcc2072-aux-v2-1-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
 <20261223-b4-qcc2072-aux-v2-1-477c63dbf9fc@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 08:53:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] Bluetooth: qca: qca_uart_setup() omits QCA_QCC2072 from
  logging disable
- [Medium] Bluetooth: hci_qca: QCA_QCC2072 missing baudrate event drop
  in qca_set_speed()
- [Low] Bluetooth: qca: unchecked size and TLV length in
  qca_combine_nvm_calib()
- [Low] Bluetooth: qca: unconditional type-4 TLV wrap in
  qca_combine_nvm_calib()
--

commit 154295c25e42584104cf913385d3e386d1fb4927
Author: Vivek Sahu <vivek.sahu@oss.qualcomm.com>

Bluetooth: qca: add QCC2072 support

This commit adds UART support for the Qualcomm QCC2072 Bluetooth
controller in btqca and hci_qca, including combining the board-specific
BCS calibration file with the NVM firmware before download.

> diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
> index 2b186de8f64da..1e77c364f4139 100644
> --- a/drivers/bluetooth/btqca.c
> +++ b/drivers/bluetooth/btqca.c
> @@ -551,6 +551,54 @@ static int qca_inject_cmd_complete_event(struct hci_=
dev *hdev)
>  	return hci_recv_frame(hdev, skb);
>  }
> =20
> +static void qca_combine_nvm_calib(struct hci_dev *hdev, u8 **data,
> +				  int *size, char *calib_name,
> +				  size_t max_size)
> +{

[ ... ]

> +	inner_len =3D *size + calib_fw->size;
> +	combined_size =3D sizeof(*outer_hdr) + inner_len;
> +	combined_data =3D vmalloc(combined_size);
> +	if (!combined_data) {
> +		bt_dev_warn(hdev,
> +			    "QCA Failed to allocate memory for file: %s",
> +			    calib_name);
> +		release_firmware(calib_fw);
> +		return;
> +	}
> +
> +	outer_hdr =3D (struct tlv_type_hdr *)combined_data;
> +	/* high 24 bits =3D payload length, low 8 bits =3D type */
> +	outer_hdr->type_len =3D cpu_to_le32((inner_len << 8) | 4);
> +	memcpy(combined_data + sizeof(*outer_hdr), *data, *size);
> +	memcpy(combined_data + sizeof(*outer_hdr) + *size,
> +	       calib_fw->data, calib_fw->size);

[Severity: Low]
Can this double-wrap an NVM file that already starts with a type-4
container header?

qca_tlv_check_data() unwraps only a single type-4 header and then hits
"if (type !=3D 2) break;" if the next header is also type 4.  If a
multi-set or pre-combined type-4 NVM file is loaded (for instance via a
custom firmware-name property), prepending another type-4 header
silently skips updating the UART baudrate, in-band sleep, deep sleep,
and BD_ADDR tags.

> +	release_firmware(calib_fw);
> +
> +	vfree(*data);
> +	*data =3D combined_data;
> +	*size =3D combined_size;
> +}

[Severity: Low]
Can inner_len and combined_size overflow or truncate when combining the
NVM and calibration files?

Both request_firmware() files can be up to INT_MAX bytes, so summing
them without an upper bound can exceed the 24-bit length field in
outer_hdr->type_len (0xffffff), narrow combined_size into a negative
signed int *size, or wrap size_t on 32-bit targets before vmalloc().
A negative size sign-extends to a huge size_t in qca_tlv_check_data()
and causes qca_download_firmware() to skip the transmit loop altogether.
Checking inner_len <=3D 0xffffff with check_add_overflow() before
vmalloc() would prevent all three.

[ ... ]

> @@ -985,6 +1054,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t bau=
drate,
>  	case QCA_WCN3991:
>  	case QCA_WCN6750:
>  	case QCA_QCA2066:
> +	case QCA_QCC2072:
>  	case QCA_WCN6855:
>  	case QCA_WCN7850:
>  		/* get fw build info */

[Severity: Medium]
Should QCA_QCC2072 also be added to the qca_disable_soc_logging() switch
in qca_uart_setup()?

Every other modern Qualcomm SoC in that switch disables controller
logging after firmware download, and the USB driver in
drivers/bluetooth/btusb_qcom.c (qbt_config_fw_logging() called from
btqcom_post_setup()) sends the same 0xFC17 / 0x14 command to disable
firmware logging on QCC2072.  Without it, diagnostic debug logging stays
enabled over UART after setup and can generate unsolicited debug traffic
that wakes the host.

> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index f8a5048e6c8a6..c0361dc0d9607 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c

[ ... ]

> @@ -1515,6 +1517,7 @@ static int qca_set_speed(struct hci_uart *hu, enum =
qca_speed_type speed_type)
>  		 * changing the baudrate of chip and host.
>  		 */
>  		switch (soc_type) {
> +		case QCA_QCC2072:
>  		case QCA_WCN3950:
>  		case QCA_WCN3988:
>  		case QCA_WCN3990:

[ ... ]

> @@ -1555,6 +1558,7 @@ static int qca_set_speed(struct hci_uart *hu, enum =
qca_speed_type speed_type)
> =20
>  error:
>  		switch (soc_type) {
> +		case QCA_QCC2072:
>  		case QCA_WCN3950:
>  		case QCA_WCN3988:
>  		case QCA_WCN3990:

[Severity: Medium]
Does QCC2072 also need to be in the two QCA_DROP_VENDOR_EVENT /
drop_ev_comp switches in qca_set_speed()?

Recent Qualcomm SoCs (WCN6750, WCN6855, and WCN7850, added in commit
c81ab223fd9d ("Bluetooth: hci_qca: Wait for baudrate change event on
WCN6750/6855/7850")) answer the raw 0xfc48 baudrate command with a
Command Complete event.  If QCC2072 behaves the same way, omitting it
from those switches lets qca_set_speed() return before the baudrate
change is confirmed and lets qca_recv_event() forward the untracked
0xfc48 event to hci_recv_frame() during firmware download, logging
unexpected event errors and delaying detection of baudrate mismatches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-qcc2072=
-aux-v2-0-477c63dbf9fc@oss.qualcomm.com?part=3D1
