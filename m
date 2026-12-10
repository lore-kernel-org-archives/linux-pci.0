Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884416;
	b=0NuMpxh0cQwgQgXspMwCxdWvn2Lu0RrhLSyaXXcbG7D/gqk8Y8GCkbVC+ZjCXZ+jHBXL
	 TgpecbEKITMZlF4kDBVzgDqq5nmWkmT6pbWtT41x2tEQ54BdT7qt1HF5wGZiR9rGZWlKh
	 RVuZTGig3fOHEa5tsPG+bQJIOrIbxRYOsJYbrkCAQELO6QU2Vg5ScQz9nMRfB9J+AA0AW
	 rZo2evG9TjEl4JxACUTBFZavd8sUZhhJ7Bu98xA/45RBr+BKD5h9kz34LKdCuEa5YOyg6
	 hCmNssvD419NYGLD8sPCGlIFd8j8l1apulH1o/0lScwnJkGrGKmuY00IKrE6n8Unryg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884416;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=p21VKV6z6NSo6wtVXzJZN4r/xmZnjkY+C+gYxkclJuA=;
	b=evpPyLzThDBKGyeuTBEu8SDLmdk+Nzxa04EeDW+WVDlax+XDjUP5vRJd6I+VCilokM9Z
	 b4jmVyOg5VUjn00HekzGfy8Ub0QcnuMDP91ko17w0PLs2GYx2aeNjrS2vGsLS23QFGpZH
	 0/KteNkk4xkbXUyTw+18fT3XcN6pZhjgf7x1zclphjgkya+L5I2JEV+1KvnMFMeK7PWOH
	 IznZqLlY8brHjnYea2KRM2FCFDwqPQASdKH9lGYyFUIMhG4Yf8XVneJwAhq8z5Cspnph0
	 esPoYj/HcxA2eWHImORIeFK9sypp0YgqZOJuvVLO5ckxBSNpa7p/gxcJ5eE+5yjkUxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbaRnGUt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241B9606A31D;
	Thu, 10 Dec 2026 06:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbaRnGUt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E0F41F00A11;
	Thu, 10 Dec 2026 06:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796884415;
	bh=p21VKV6z6NSo6wtVXzJZN4r/xmZnjkY+C+gYxkclJuA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MbaRnGUtKZlLADR3FAoPK0DeCYXre5ooYTRaNA/OG7suM2BNjoIFyJ8obDf01bPF9
	 Qikh2b0je1gjDoWtVyLpwDq2SXg/ICbf+/SqZdeeu2beObTE6N/7AzCk+7rBzpyTy6
	 RMmIcyQ+d7Dp+FwrFWv75Evh1zTgqJkCpy2+rW/wNO8Jkwf9C+M1LVcQ/VGalGu/R0
	 Ow1+8+bt58dERqEK4x6Qn12drg70u9357aAixbArk2+2uvTIp24fH7bBx52FdqGcDP
	 D5fAVRCjFFpB7B66VpbrD9mXRBn5+w62VYo+h8ds/9T+2FUbcUPOSUvfywIf/ywgzp
	 e43xttgTi7IDQ==
Message-ID: <caa2b47f-3425-4f34-85a8-b6ed436ddede@kernel.org>
Date: Thu, 10 Dec 2026 07:33:28 +0100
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
Subject: Re: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
To: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 Rama Krishna <rama.krishna@oss.qualcomm.com>,
 Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
 Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Shazad Hussain <shazad.hussain@oss.qualcomm.com>
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
 <20261209-didactic-eager-coot-ae6f5f@quoll>
 <CAMyL0qMRJX1-QOakf_4rO_=jo90hwZd0gOkgKuQLtEoPwacOvg@mail.gmail.com>
 <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org>
 <CAMyL0qN5B5wq1JRAjUj4xxUiUphM8Wsw+Z480J0n7Qf46VDdSw@mail.gmail.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <CAMyL0qN5B5wq1JRAjUj4xxUiUphM8Wsw+Z480J0n7Qf46VDdSw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10/12/2026 06:41, Mrinmay Sarkar wrote:
> On Wed, Dec 9, 2026 at 7:24 PM Krzysztof Kozlowski <krzk@kernel.org> wrote:
>>
>> On 09/12/2026 12:09, Mrinmay Sarkar wrote:
>>> On Wed, Dec 9, 2026 at 1:58 PM Krzysztof Kozlowski <krzk@kernel.org> wrote:
>>>>> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
>>>>> index 1f2d098b8638..349099e300da 100644
>>>>> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
>>>>> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
>>>>> @@ -16,7 +16,12 @@ description:
>>>>>
>>>>>  properties:
>>>>>    compatible:
>>>>> -    const: qcom,pcie-sa8255p
>>>>> +    oneOf:
>>>>> +      - const: qcom,pcie-sa8255p
>>>>> +      - items:
>>>>> +          - enum:
>>>>> +              - qcom,nord-pcie-fw
>>>>> +          - const: qcom,pcie-sa8255p
>>>>
>>>> So how is PCIe called on Nord withut firmware managed?
>>>>
>>>> Best regards,
>>>> Krzysztof
>>>
>>> Thanks Krzysztof for the review.
>>>
>>> Nord has separate non firmware-managed and firmware-managed PCIe
>>> implementations. The non firmware-managed controller is identified
>>> by qcom,nord-pcie, whereas the firmware-managed controller is
>>> identified by qcom,nord-pcie-fw.
>>
>> Hm, are you sure you did not invent a new naming now?
>>
>> Best regards,
>> Krzysztof
> 
> Thanks Krzysztof.
> qcom,nord-pcie is the existing compatible for the non firmware-managed
> PCIe controller.
> This patch introduces qcom,nord-pcie-fw for the firmware-managed implementation.

You are not solving any comments by repeating what you already said.

Best regards,
Krzysztof
