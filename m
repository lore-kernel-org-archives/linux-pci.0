Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958716;
	b=ryhdMeHdPL/DyjxL6/ZLKcuOdi+llxnK/3lhKsFiSZRKSkyV+HVVIl8JknaTRj1w48up
	 ev2MwCIACGk1EIACWRGS9z5vcVLrhIhf3uwz/2YuEjny24M2c3OcsdRc36LzoJnspMlAL
	 dqaDQhtw/M3n+eG9xNo2nwEZV60GRXGyvPK8HTZyp+E2koxZcRYJWi07oQCRAy14cHpSP
	 0FNLU1pWXsCriTdQy/N3FTJxWSwcT84+76i3rp0xbC5/y3WdFhGPGomYBdBhxq9cR1N4b
	 uVJS0braLx1Uy6QM0/TgSWyxllO4ItAvLSn+P7Rq4n1g5tnj+TdUU/8pY+bH86gr2Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
	b=Ph6LfVV0vrGI335/6nZxkPH13OYQzB7ZE5GK+OlY2gbTbGyAvx5uTYmADvOPgFuLJPNz
	 uhCVJPtbPp1ppF1XiTAm2ba3ltzuyf7sPlKRaA1LNPM99Zj2BDwrfMYrJ+hGB6petU9DH
	 jv+lzdJNSYYmFzzZMetLfrAXA7HW9EiXafNmpMVd4bBTOlob6V6Ye+S2Gd5u1GOx3nmuy
	 mJpZfjnGvosTlUSQQtKSmbw0iA9Au/OlhwrD7ePkBH6q7IJ/RO64Xqqq60L8N5RSVeqLd
	 M9YGM1rV2aE4VUavPMMTK4oFs52UqepvYgAS7NdlpRlC14OYUXyCbXvVNLJZAmYbpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TxT/TSDI";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B1A606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 16:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B1A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxT/TSDI
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso1831299eec.0
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 08:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958715; x=1798563515; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
        b=TxT/TSDI/ucxGGAkjpZbPCYIoc2Ux2Fs64svsb2YlBCcachlvYaFpnmDVPNa68fHny
         QJpl9zeswxFp2jTzRsGXGv7dAFfKFx4TRXURUzLwOyWpjje+XGeAMPGdaHqXoO1yMZnp
         MbQdej9IMH+Ly+8pr1gW3J8PUeEnq9Bja/BrLXrw3MoysNOWsruZrDBiIA35w0zV7xQp
         oFalgE6l4qVocGjEL2H7ElhLd/HNLrnGXGWOfNNkYtUgeVQNRH9R0vEBtivjUWPMOT6i
         ri6WTgNsYbjbuN5sGtUxlqL8IH6wFlyZQAeBMCdyNtwr2HFgJTWarIkdoDNidsvpkhj8
         PhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958715; x=1798563515;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
        b=rd6BL71oUOR4SHsdEZwGxaSO/EJCAY69u8t63U0M1I00meEJhGgRW3wO34/zJg1WX9
         FBfR/gh/41inyvJ2BAPGE0UPOBuE3pmEj6IIAYozbUEcYSR3fizXnE8I578syOc+tnK6
         IHxy7VLrOBlWog6NiWcST5ir64vW7RyZLx5qoAV88Gx0d04tUGSJclKLzz/fZur2xD80
         /RdXQeGOPd/bAuQr35ohBAeXidjWKjWju04gKcbCAx+otWhSiiDComstcXEw8T0v/iBL
         surpKSlV1E/QVrs7yUwKY6RXV3JeItP5E/Y2WbN9DyxCaD7JmQ7hyesnsW6ry+TiIpE2
         UXgw==
X-Gm-Message-State: AB4q+uEUzAJRkyG9SooQwU6OeacWJXOQ/d2s1Sa1X9228Ckqg3WQsJCF
	K7gvumpaByj5Eilr8GRSHjIsblPdNnJZRQGtPYWluXoY8PUGPObwtyYT
X-Gm-Gg: AZFdTZeuXIgvsoEPyBQ3zcGGoGAewUOKre0nmOwRlvRaxDcIqYZnpdvDBFgHFpJFxqk
	vQDXMj0AI2sEAl3a4ZiunP6uxVOp959oQS6+8Rs6xlRZwTa4IX685DkG5aTggO0XJwrnLjSDglu
	b9bZvaD6e5Awkn6JE6rNuQCDrAndGY8YRoeUBalQC/4ZIxOtNiwx2jCHzaXpLgNb91zNJ4N2vmI
	7wZVFQ7wBx7dZAxV8XDJKcJKFltlhtEUTfbkf8XCPsriJPIutrEHd2udtPmmf/rcgCBh/MDLPqd
	ObfqVGkO2Am57HVHkNCgBneWTz/55dblMEKano2gBHoidu9K5rVxVjcGBF/nir+w5Dgxw3Wbp3k
	fgTMA5AFqAJwmJpzldQbS20i6eGXtom/Dlmg/6vvU5FAHMV5iidvjvmthCkJrziSQRB796+bSBX
	0IKd4lR3VDeQT3rJZKfJZb/zsAsJeQ7PHxVvPNda4zsZEAni8CxEbj1zy+8qeIoCnMDl9WWJpS5
	UGaD97C3QYbfMVYPjTL1HBX6vGbfiw+B3pHfoBInF+rZOfZXJ5/1fQc0zPnMakIEncL+PPUec53
	RjO3ku4bN4e2bcS72Ccx1VmxyTDN6bdDxeHgoloVm/aju5dv3bDTpx/j+cD8IrfX4DDHVf0E3Vf
	gK1EsMIycvcYC5Z96skjiFO24V704FfpASrGcpCgY
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr3478019eec.4.1797958714993;
        Tue, 22 Dec 2026 08:58:34 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm35052953eec.10.2026.12.22.08.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:58:34 -0800 (PST)
Date: Tue, 22 Dec 2026 23:58:30 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof Wilczynski <kwilczynski@kernel.org>,
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: qcom: Do not power off a PHY whose power-on
 failed
Message-ID: <20261222165830.Pf13E%mhudan21@gmail.com>
In-Reply-To: <20261124151615.SjIkx%mhudan21@gmail.com>
References: <20261124151615.SjIkx%mhudan21@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

A ping on this one, four weeks on. No rush intended - I would just rather
find out it needs reworking than leave it sitting.

It still describes current code and still applies: in linux-next
next-20261221, qcom_pcie_phy_power_on() answers a failed phy_power_on()
with the whole-list qcom_pcie_phy_power_off(), and still returns bare from
a failed phy_set_mode_ext() with earlier ports left powered.

The one thing I would ask a reviewer to weigh is that this is not cleanup
hygiene. phy_power_off() on a port whose phy_power_on() never completed
takes phy->power_count to -1, and that outlives the failed attempt: the
next phy_power_on() merely brings the count back to 0 without reaching the
provider, so the PHY is never powered up again and nothing reports an
error. Where the PHY has a supply regulator, the same call also disables it
unbalanced, which the regulator core answers with a WARN. A host init that
fails at probe is fatal anyway, which is why this stays invisible there -
it becomes reachable the moment host init is retried on an already-probed
controller, as qcom_pcie_resume_noirq() does through
qcom_pcie_host_init().

Happy to resend it rebased, to split the phy_set_mode_ext() hunk out if
that reads better, or to drop it if you would rather this function were
fixed as part of a wider rework.

Thanks,
Muhammad Huda Nugroho
