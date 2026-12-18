Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608190;
	b=jDk2ReItTE9IxyfXTPEjH5sZ1cpK19ssn5uwQGMR3PjqFv6Q05Q9q+CnCUnKzOjxNmSq
	 wA300UlQIbFlytt64uxTT24rQ1rmKPHowhcwVzxxT0b1/Blj0XhU3l3HyBAHjShkzxnep
	 T7m9lrhWWAxdmSNk6qIlVx14VcdWz2tt+gDS8hZeYgYBpLBLdhvobuiKGIJiex7xrjPul
	 hpCDYbn1o3i0srJhry8jK3sfSJw+xWLdyMMjadYGRqF9WewufLYmnQB320q/Hr+OmUVSy
	 0gsBq/ZVuTeo8t7Kn3U8VzttyOa8LH06e6KhUysCpGVGGXrJanBSufnjTgOrBBwacdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608190;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Reply-To:To:Cc:Subject:Date:
	 X-OQ-MSGID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HKCU/0ciZbxUeUITXNZNwEME7d2PcBhaT4VBPOwA/40=;
	b=Qu8QpBl5Nz2NFjG2G5MyA8QY7bLOItJe5pbkqfK0FIcYBD6BeioK8ogHik+485xMcxWe
	 eO+nUOhAM6GFSEBdQluaVpIEnCY1T8pG58WB5nHKf/lFI0qTYV7R0OHE/hAygstADsuyL
	 1JYVfSI9XfBntwHyxbsPZ5+VqNlV5F5e6jGFT0eKcP679zHkfvwDQ9e4f06cAAWctI7EU
	 4n44BWjKzIZY4xztdpVMVTZ79z2B6293DYIUOtN7QwfGUTzz8I+Gz7HQM3nNiSinbRBoz
	 MlmHrvQsnewiNqMtFR5zl7dljOpUn0Is0v62i3RzP/lckxx5g6Tq5HTecaNPf187uxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hO0ztA+u;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C52606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hO0ztA+u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797608179; bh=HKCU/0ciZbxUeUITXNZNwEME7d2PcBhaT4VBPOwA/40=;
	h=From:Reply-To:To:Cc:Subject:Date:In-Reply-To:References;
	b=hO0ztA+ufgIIQM89rsjeoQDmylluFe9rnL2SCoFEwTbV9LC0qwyf/TQJaNjStZEMn
	 gt9flsJIuj12/IxWGLpQxxvKHTjlpPQ2aRBYMda/XkMst4avg25KLzr+2ulZZgUuim
	 5i16yQydUZe3nCZDEoJVz1JZyvjsHdicXqzT86UA=
Received: from [127.0.1.1] ([2409:8a7c:2450:7891:dd0e:cd09:6aa2:2dcb])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 9102BCA9; Fri, 18 Dec 2026 23:36:16 +0800
X-QQ-mid: xmsmtpt1797608176tbfpos34f
Message-ID: <tencent_515DAEB8ADD55DC97B68F39F77D06824E106@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5EvF8Jms1MI9LSUXKjpW08g44RJR1wLL0n/HeXtwNCRXbhilxLV
	 GlZrjgkON91O3hIBSA869gsLPHPlM9ChAx7SzAK9zSXWa/PiOsTcXL22ujH7wx1we0CLzrqlNi8T
	 /4KP4tjld4TEnynZIY4Q/nLEgSXDrgvZNK9TXEckj5k8cdBhOTkPajHBHqKog79nDmBVrf8gZNPB
	 xd5h/a8r2Vt+hGxRwnqUizJMJW1yDT+x1k3+Ec8yo9TgNMhnwG8oM/HA0+PGQj8gL/EKEvwtavsQ
	 kG1W9AZZtBPbiNgemCzLMCygq/lbXWfHBYBEJJsjrIwUSFZGWQ/SEnja9vxKzqQ6WnE68qnVPR+J
	 vTlNBDm865gCPQq71Zez3oILIsqT3D9M66mYmppdt1DVPcWgWI+1r70WMenZyElRx9PqR0U+XbQL
	 7EnQo98bHnE4myzEVb9KDUYKV73gR8keVk6jv//6meG+qC6gi2YKRDMOTRfG5hESQUmikoYDWmFU
	 UTuSx9p8X0VMcxx6HhXQjN10EZ0CFVeI+U166EaXDenXxOXkPGhfm/uHZIfI0SI7eWnxWx4w2+iB
	 1jTLdJjdIS1BUKFFV5J+6eG2Z9kjtrdN9NOi25n2QAxciPsH2Bq0XlOvDyBAICnNwylm24kzKTHL
	 ZE45WVjHYfDiiPHG6sGAbWRyCCJ0DOCn7J44XvmRdnI1BxdXf68X9ShUCLM/IQGHu9tqRm3Ax6Re
	 7BWjYCt362umFLGuYtruulheYKhcGlB8ewcobBVUTfhbfnK22WO8TdpajyUVnmXm8leS01RWUAt1
	 NrUotIsSyhDhNtcXY+XdSFLr6uDP3Tk2qQC2JXwcJn40gQsIJOqxAihZKUE92vymETvR1MhCRbLT
	 4jXCFVE/qf1ECkY2HRQFcIO/mgMsukV0EdGpTNjHcNHMQgvlvE2iuo0MUWgxgQLziKJ1da8dWwgz
	 YzqHAM4scsG1jgnYl95gBMnDlkT0q4ueToGVK4V0zFvJzFcksztzuGU4X16OC/9G8uw6iaHjw98z
	 BNxC00Fbv3bRbIk/w//koeXFj/0U7S2pZAvml2ky+DOPndfeZdCZspC9aMBU2A9IuT3bgRigI7wz
	 kBi8KJ
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jiang Tianyou <jiangtianyou189@qq.com>
Reply-To: Jiang Tianyou <jiangtianyou189@gmail.com>
To: krishna.chundru@oss.qualcomm.com, jingoohan1@gmail.com,
 lpieralisi@kernel.org, kwilczynski@kernel.org, bhelgaas@google.com,
 mani@kernel.org
Cc: jiangtianyou189@gmail.com, robh@kernel.org, rathodpriyank@google.com,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] PCI: dwc: Do not treat all-ones read as enabled iATU
Date: Fri, 18 Dec 2026 15:36:15 -0000
X-OQ-MSGID: <179760817584.183253.3543096344907715787@qq.com>
In-Reply-To: <84a7c06c-843b-4912-9ca7-71d1b47553c2@oss.qualcomm.com>
References: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
 <84a7c06c-843b-4912-9ca7-71d1b47553c2@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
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

On 12/18/2026 7:03 PM, Krishna Chaitanya Chundru wrote:
> Still there is no explanation why you will log floods, you might see atmost
> one or two logs only, lets for current config access you will see all F's, =
but
> for next transaction you will see link not up and atu setup itself will not=
 be
> called.
>
> dw_pcie_link_up() is indeed racy that is why we are having this patch to
> address it, but I don't see why we will see flood of logs.
>
> Let me know if I miss something here.

Hi Krishna,

What I observed on Exynos 7420 is not just a one-off race during link
down: after a sudden link-down/retrain, the ELBI LTSSM register returns
to L0 so dw_pcie_link_up() continues to return true on all subsequent
transactions, while the DWC DBI/iATU slave interface remains stuck
returning 0xffffffff until the controller is hard-reset.

In that state, every subsequent downstream config access (for example
during driver error handling or config space reads) passes the link-up
check and hits dw_pcie_prog_outbound_atu() repeatedly, which floods the
kernel log without ratelimiting.

On platforms where it only happens once or twice, dev_err_ratelimited()
behaves identically to dev_err().

Best regards,
Jiang Tianyou

